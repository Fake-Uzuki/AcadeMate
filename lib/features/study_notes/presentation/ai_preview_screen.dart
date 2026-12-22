import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../flashcards/presentation/flashcards_providers.dart';
import '../domain/ai_models.dart';
import 'study_notes_providers.dart';

class AiPreviewScreen extends ConsumerStatefulWidget {
  const AiPreviewScreen({
    super.key,
    required this.noteId,
    required this.preview,
    required this.outputLanguage,
  });

  final String noteId;
  final AiStudyAidPreview preview;
  final String outputLanguage;

  @override
  ConsumerState<AiPreviewScreen> createState() => _AiPreviewScreenState();
}

class _AiPreviewScreenState extends ConsumerState<AiPreviewScreen> {
  late final TextEditingController _summaryTitleController;
  late final TextEditingController _summaryBodyController;
  late final TextEditingController _deckTitleController;
  late final TextEditingController _quizTitleController;
  String? _selectedExistingDeckId;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _summaryTitleController =
        TextEditingController(text: widget.preview.summary?.title ?? '');
    _summaryBodyController = TextEditingController(
      text: widget.preview.summary?.summaryMarkdown ?? '',
    );
    _deckTitleController = TextEditingController(
      text: widget.preview.suggestedDeckTitle ?? 'AI Study Deck',
    );
    _quizTitleController = TextEditingController(
      text: widget.preview.suggestedQuizTitle ?? 'AI Practice Quiz',
    );
  }

  @override
  void dispose() {
    _summaryTitleController.dispose();
    _summaryBodyController.dispose();
    _deckTitleController.dispose();
    _quizTitleController.dispose();
    super.dispose();
  }

  Future<void> _saveSelected() async {
    setState(() => _saving = true);
    try {
      final notesRepo = ref.read(studyNotesRepositoryProvider);
      final fcRepo = ref.read(flashcardsRepositoryProvider);
      final p = widget.preview;

      // 1. Save summary if checked
      if (p.summary != null && p.summary!.selected && notesRepo != null) {
        await notesRepo.saveSummary(
          noteId: widget.noteId,
          title: _summaryTitleController.text.trim().isEmpty
              ? p.summary!.title
              : _summaryTitleController.text.trim(),
          lengthPreset: p.summary!.lengthPreset,
          outputLanguage: widget.outputLanguage,
          summaryMarkdown: _summaryBodyController.text.trim().isEmpty
              ? p.summary!.summaryMarkdown
              : _summaryBodyController.text.trim(),
          keyConcepts: p.summary!.keyConcepts,
          takeaways: p.summary!.takeaways,
          isEdited: _summaryTitleController.text.trim() != p.summary!.title ||
              _summaryBodyController.text.trim() != p.summary!.summaryMarkdown,
          modelUsed: p.modelUsed,
        );
      }

      // 2. Save selected flashcards
      final selectedCards = p.flashcards.where((c) => c.selected).toList();
      String? targetDeckId = _selectedExistingDeckId;
      if (selectedCards.isNotEmpty && fcRepo != null) {
        targetDeckId ??= await fcRepo.saveDeck(
          title: _deckTitleController.text.trim().isEmpty
              ? 'AI Study Deck'
              : _deckTitleController.text.trim(),
          noteId: widget.noteId,
        );
        for (var i = 0; i < selectedCards.length; i++) {
          final c = selectedCards[i];
          await fcRepo.saveCard(
            deckId: targetDeckId,
            frontText: c.front,
            backText: c.back,
            hint: c.hint,
            source: 'ai',
          );
        }
      }

      // 3. Save selected quiz questions
      final selectedQuestions = p.questions.where((q) => q.selected).toList();
      if (selectedQuestions.isNotEmpty && fcRepo != null) {
        final quizId = await fcRepo.saveQuiz(
          title: _quizTitleController.text.trim().isEmpty
              ? 'AI Practice Quiz'
              : _quizTitleController.text.trim(),
          noteId: widget.noteId,
          deckId: targetDeckId,
          source: 'ai',
        );
        for (var i = 0; i < selectedQuestions.length; i++) {
          final q = selectedQuestions[i];
          await fcRepo.saveQuestion(
            quizId: quizId,
            questionType: q.questionType,
            prompt: q.prompt,
            options: q.options,
            correctOptionIndex: q.correctOptionIndex,
            acceptedAnswers: q.acceptedAnswers,
            explanation: q.explanation,
            position: i * 1000,
          );
        }
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Selected AI study items saved!')),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Save failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.preview;
    final decks = ref.watch(decksProvider).asData?.value ?? const [];

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('AI Preview'),
          bottom: TabBar(
            tabs: [
              Tab(text: p.summary == null ? 'Summary (0)' : 'Summary (1)'),
              Tab(
                text:
                    'Cards (${p.flashcards.where((c) => c.selected).length})',
              ),
              Tab(
                text:
                    'Quiz (${p.questions.where((q) => q.selected).length})',
              ),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton.icon(
              onPressed: _saving ? null : _saveSelected,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_outlined),
              label: Text(_saving ? 'Saving...' : 'Save Selected'),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            // Summary Tab
            p.summary == null
                ? const Center(child: Text('No summary generated.'))
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Save this summary'),
                        value: p.summary!.selected,
                        onChanged: (v) =>
                            setState(() => p.summary!.selected = v ?? true),
                      ),
                      TextField(
                        controller: _summaryTitleController,
                        decoration:
                            const InputDecoration(labelText: 'Summary Title'),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _summaryBodyController,
                        maxLines: 10,
                        decoration:
                            const InputDecoration(labelText: 'Summary Markdown'),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Key Concepts (${p.summary!.keyConcepts.length})',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 6),
                      ...p.summary!.keyConcepts.map(
                        (c) => ListTile(
                          dense: true,
                          title: Text(c.term),
                          subtitle: Text(c.definition),
                        ),
                      ),
                    ],
                  ),

            // Flashcards Tab
            p.flashcards.isEmpty
                ? const Center(child: Text('No flashcards generated.'))
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      DropdownButtonFormField<String?>(
                        initialValue: _selectedExistingDeckId,
                        decoration:
                            const InputDecoration(labelText: 'Target Deck'),
                        items: [
                          const DropdownMenuItem<String?>(
                            value: null,
                            child: Text('Create New Deck'),
                          ),
                          ...decks.map(
                            (d) => DropdownMenuItem<String?>(
                              value: d.id,
                              child: Text('Append to: ${d.title}'),
                            ),
                          ),
                        ],
                        onChanged: (v) =>
                            setState(() => _selectedExistingDeckId = v),
                      ),
                      if (_selectedExistingDeckId == null) ...[
                        const SizedBox(height: 10),
                        TextField(
                          controller: _deckTitleController,
                          decoration:
                              const InputDecoration(labelText: 'New Deck Title'),
                        ),
                      ],
                      const SizedBox(height: 12),
                      ...p.flashcards.map(
                        (c) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: CheckboxListTile(
                            value: c.selected,
                            onChanged: (v) =>
                                setState(() => c.selected = v ?? false),
                            title: Text(c.front),
                            subtitle: Text(c.back),
                          ),
                        ),
                      ),
                    ],
                  ),

            // Quiz Tab
            p.questions.isEmpty
                ? const Center(child: Text('No quiz questions generated.'))
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      TextField(
                        controller: _quizTitleController,
                        decoration:
                            const InputDecoration(labelText: 'Quiz Title'),
                      ),
                      const SizedBox(height: 12),
                      ...p.questions.map(
                        (q) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: CheckboxListTile(
                            value: q.selected,
                            onChanged: (v) =>
                                setState(() => q.selected = v ?? false),
                            title: Text(q.prompt),
                            subtitle: Text(
                              '${q.questionType.toUpperCase()} · ${q.explanation}',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
