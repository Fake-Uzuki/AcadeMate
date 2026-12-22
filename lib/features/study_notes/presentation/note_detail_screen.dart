import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../domain/ai_models.dart';
import 'ai_preview_screen.dart';
import 'study_notes_providers.dart';

class NoteDetailScreen extends ConsumerStatefulWidget {
  const NoteDetailScreen({super.key, required this.noteId});

  final String noteId;

  @override
  ConsumerState<NoteDetailScreen> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends ConsumerState<NoteDetailScreen> {
  final _titleController = TextEditingController();
  final _subjectController = TextEditingController();
  final _contentController = TextEditingController();
  bool _hydrated = false;
  AiGenerationStage _stage = AiGenerationStage.idle;
  String? _aiError;

  @override
  void dispose() {
    _titleController.dispose();
    _subjectController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _saveNote(LocalNote note) async {
    await ref.read(studyNotesRepositoryProvider)?.saveNote(
          id: note.id,
          title: _titleController.text,
          subject: _subjectController.text,
          sourceType: note.sourceType,
          rawContent: _contentController.text,
          storagePath: note.storagePath,
          mimeType: note.mimeType,
          fileSizeBytes: note.fileSizeBytes,
          extractionStatus: note.extractionStatus,
          languageCode: note.languageCode,
        );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Note saved locally & queued for sync.')),
      );
    }
  }

  Future<void> _openGenerateSheet(LocalNote note) async {
    var genSummary = true;
    var genFlashcards = true;
    var genQuiz = true;
    var lengthPreset = 'medium';
    var language = 'auto';
    var flashcardCount = 8;
    var quizCount = 5;
    final questionTypes = {'mcq', 'true_false'};

    final go = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Generate with AI',
                  style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Summary + Key Concepts'),
                  value: genSummary,
                  onChanged: (v) =>
                      setSheetState(() => genSummary = v ?? false),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Flashcards'),
                  value: genFlashcards,
                  onChanged: (v) =>
                      setSheetState(() => genFlashcards = v ?? false),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Practice Quiz'),
                  value: genQuiz,
                  onChanged: (v) => setSheetState(() => genQuiz = v ?? false),
                ),
                DropdownButtonFormField<String>(
                  initialValue: lengthPreset,
                  decoration:
                      const InputDecoration(labelText: 'Summary Length'),
                  items: const [
                    DropdownMenuItem(value: 'short', child: Text('Short')),
                    DropdownMenuItem(value: 'medium', child: Text('Medium')),
                    DropdownMenuItem(value: 'detailed', child: Text('Detailed')),
                  ],
                  onChanged: (v) {
                    if (v != null) setSheetState(() => lengthPreset = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: language,
                  decoration: const InputDecoration(labelText: 'Language'),
                  items: const [
                    DropdownMenuItem(value: 'auto', child: Text('Auto-detect')),
                    DropdownMenuItem(value: 'en', child: Text('English')),
                    DropdownMenuItem(value: 'fil', child: Text('Filipino')),
                    DropdownMenuItem(value: 'es', child: Text('Spanish')),
                  ],
                  onChanged: (v) {
                    if (v != null) setSheetState(() => language = v);
                  },
                ),
                if (genFlashcards) ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text('Flashcards: $flashcardCount'),
                      Expanded(
                        child: Slider(
                          value: flashcardCount.toDouble(),
                          min: 3,
                          max: 30,
                          divisions: 27,
                          onChanged: (v) =>
                              setSheetState(() => flashcardCount = v.round()),
                        ),
                      ),
                    ],
                  ),
                ],
                if (genQuiz) ...[
                  Row(
                    children: [
                      Text('Quiz questions: $quizCount'),
                      Expanded(
                        child: Slider(
                          value: quizCount.toDouble(),
                          min: 3,
                          max: 20,
                          divisions: 17,
                          onChanged: (v) =>
                              setSheetState(() => quizCount = v.round()),
                        ),
                      ),
                    ],
                  ),
                  Wrap(
                    spacing: 6,
                    children: ['mcq', 'true_false', 'short_answer'].map((t) {
                      return FilterChip(
                        label: Text(t.replaceAll('_', ' ').toUpperCase()),
                        selected: questionTypes.contains(t),
                        onSelected: (sel) => setSheetState(() {
                          if (sel) {
                            questionTypes.add(t);
                          } else if (questionTypes.length > 1) {
                            questionTypes.remove(t);
                          }
                        }),
                      );
                    }).toList(),
                  ),
                ],
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: (!genSummary && !genFlashcards && !genQuiz)
                      ? null
                      : () => Navigator.pop(ctx, true),
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('Generate Preview'),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (go != true || !mounted) return;
    await _saveNote(note);

    final outputs = <String>[
      if (genSummary) 'summary',
      if (genFlashcards) 'flashcards',
      if (genQuiz) 'quiz',
    ];

    setState(() {
      _stage = AiGenerationStage.generating;
      _aiError = null;
    });

    try {
      final repo = ref.read(studyNotesRepositoryProvider);
      if (repo == null) return;
      final freshNote = note.copyWith(
        title: _titleController.text.trim(),
        rawContent: Value(_contentController.text),
      );
      final preview = await repo.generateStudyAid(
        note: freshNote,
        outputs: outputs,
        lengthPreset: lengthPreset,
        language: language,
        flashcardCount: flashcardCount,
        quizCount: quizCount,
        questionTypes: questionTypes.toList(),
      );
      if (!mounted) return;
      setState(() => _stage = AiGenerationStage.previewReady);
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => AiPreviewScreen(
            noteId: note.id,
            preview: preview,
            outputLanguage: language,
          ),
        ),
      );
      if (mounted) setState(() => _stage = AiGenerationStage.idle);
    } catch (e) {
      if (mounted) {
        setState(() {
          _stage = AiGenerationStage.error;
          _aiError = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final notes = ref.watch(notesProvider).asData?.value ?? const [];
    final note = notes.where((n) => n.id == widget.noteId).firstOrNull;
    final repo = ref.watch(studyNotesRepositoryProvider);
    final theme = Theme.of(context);

    if (note == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Note')),
        body: const Center(child: Text('Note not found.')),
      );
    }

    if (!_hydrated) {
      _hydrated = true;
      _titleController.text = note.title;
      _subjectController.text = note.subject ?? '';
      _contentController.text = note.rawContent ?? '';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(note.sourceType.toUpperCase()),
        actions: [
          IconButton(
            tooltip: 'Save note',
            icon: const Icon(Icons.save_outlined),
            onPressed: () => _saveNote(note),
          ),
          IconButton(
            tooltip: 'Delete note',
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              await repo?.softDeleteNote(note.id);
              if (context.mounted) Navigator.pop(context);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (note.extractionStatus == 'failed' || _aiError != null) ...[
            Card(
              color: theme.colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _aiError ??
                          'Last AI extraction failed (${note.extractionError}). '
                              'Your uploaded note is safely preserved — tap Retry anytime.',
                      style: TextStyle(color: theme.colorScheme.onErrorContainer),
                    ),
                    const SizedBox(height: 6),
                    TextButton.icon(
                      onPressed: _stage == AiGenerationStage.generating
                          ? null
                          : () => _openGenerateSheet(note),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry AI Generation'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Note Title'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _subjectController,
            decoration: const InputDecoration(labelText: 'Subject (optional)'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _contentController,
            maxLines: 8,
            decoration: InputDecoration(
              labelText: note.sourceType == 'text'
                  ? 'Study Notes Content'
                  : 'Extracted / Additional Text',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _stage == AiGenerationStage.generating
                ? null
                : () => _openGenerateSheet(note),
            icon: _stage == AiGenerationStage.generating
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.auto_awesome),
            label: Text(
              _stage == AiGenerationStage.generating
                  ? 'Generating with Gemini...'
                  : 'Summarize / Generate Cards & Quiz',
            ),
          ),
          const SizedBox(height: 20),
          Text('Saved Summaries', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          if (repo != null)
            StreamBuilder<List<LocalNoteSummary>>(
              stream: repo.watchSummariesForNote(note.id),
              builder: (ctx, snap) {
                final summaries = snap.data ?? const [];
                if (summaries.isEmpty) {
                  return const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('No summaries saved for this note yet.'),
                    ),
                  );
                }
                return Column(
                  children: summaries
                      .map(
                        (s) => Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ExpansionTile(
                            title: Text(s.title),
                            subtitle: Text(
                              '${s.lengthPreset}${s.isEdited ? ' · Edited' : ''}',
                            ),
                            trailing: IconButton(
                              tooltip: 'Delete summary',
                              icon: const Icon(Icons.delete_outline, size: 18),
                              onPressed: () => repo.softDeleteSummary(s.id),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(14),
                                child: Text(s.summaryMarkdown),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                );
              },
            ),
        ],
      ),
    );
  }
}
