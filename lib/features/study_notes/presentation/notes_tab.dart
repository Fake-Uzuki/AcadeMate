import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'note_detail_screen.dart';
import 'study_notes_providers.dart';

class NotesTab extends ConsumerWidget {
  const NotesTab({super.key});

  Future<void> _createTextNote(BuildContext context, WidgetRef ref) async {
    final titleController = TextEditingController();
    final subjectController = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Text Note'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(labelText: 'Subject (optional)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    final title = titleController.text;
    final subject = subjectController.text;
    titleController.dispose();
    subjectController.dispose();
    if (ok != true || title.trim().isEmpty) return;

    final noteId = await ref.read(studyNotesRepositoryProvider)?.saveNote(
          title: title,
          subject: subject,
          sourceType: 'text',
        );
    if (noteId != null && context.mounted) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => NoteDetailScreen(noteId: noteId)),
      );
    }
  }

  Future<void> _pickPdf(BuildContext context, WidgetRef ref) async {
    final repo = ref.read(studyNotesRepositoryProvider);
    if (repo == null) return;
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['pdf'],
      );
      final file = files.firstOrNull;
      if (file == null) return;
      final bytes = await file.readAsBytes();

      final noteId = await repo.createNoteAndUploadFile(
        title: file.name.replaceAll('.pdf', ''),
        sourceType: 'pdf',
        bytes: bytes,
        mimeType: 'application/pdf',
        extension: 'pdf',
        localFilePath: file.path,
      );
      if (context.mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => NoteDetailScreen(noteId: noteId)),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('PDF upload failed: $e')),
        );
      }
    }
  }

  Future<void> _pickImage(
    BuildContext context,
    WidgetRef ref,
    ImageSource source,
  ) async {
    final repo = ref.read(studyNotesRepositoryProvider);
    if (repo == null) return;
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        maxWidth: 2048,
        maxHeight: 2048,
        imageQuality: 85,
      );
      if (picked == null) return;
      final Uint8List bytes = await picked.readAsBytes();
      final ext = picked.name.split('.').last.toLowerCase();
      final mime = switch (ext) {
        'png' => 'image/png',
        'webp' => 'image/webp',
        _ => 'image/jpeg',
      };

      final noteId = await repo.createNoteAndUploadFile(
        title: 'Scanned Note ${DateTime.now().toIso8601String().substring(0, 10)}',
        sourceType: 'image',
        bytes: bytes,
        mimeType: mime,
        extension: ext,
        localFilePath: picked.path,
      );
      if (context.mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => NoteDetailScreen(noteId: noteId)),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Image upload failed: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notes = ref.watch(notesProvider).asData?.value ?? const [];
    final usage = ref.watch(aiUsageSummaryProvider).asData?.value ??
        (requestsToday: 0, dailyLimit: 20, tokensMonth: 0, costMonthUsd: 0.0);
    final theme = Theme.of(context);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showModalBottomSheet(
          context: context,
          builder: (ctx) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.note_add_outlined),
                  title: const Text('New Text Note'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _createTextNote(context, ref);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.picture_as_pdf_outlined),
                  title: const Text('Upload PDF (≤ 10 MB)'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _pickPdf(context, ref);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library_outlined),
                  title: const Text('Pick Note Image (JPEG / PNG / WebP)'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _pickImage(context, ref, ImageSource.gallery);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.camera_alt_outlined),
                  title: const Text('Scan with Camera'),
                  onTap: () {
                    Navigator.pop(ctx);
                    _pickImage(context, ref, ImageSource.camera);
                  },
                ),
              ],
            ),
          ),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Note'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, color: theme.colorScheme.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AI Quota: ${(usage.dailyLimit - usage.requestsToday).clamp(0, usage.dailyLimit)} / ${usage.dailyLimit} left today',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '${usage.tokensMonth} tokens this month · ~\$${usage.costMonthUsd.toStringAsFixed(4)} est.',
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (notes.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No study notes yet. Tap + Note to paste text, upload a PDF, or scan a lecture photo!',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            ...notes.map((n) {
              final icon = switch (n.sourceType) {
                'pdf' => Icons.picture_as_pdf_outlined,
                'image' => Icons.image_outlined,
                _ => Icons.description_outlined,
              };
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: Icon(icon),
                  title: Text(n.title),
                  subtitle: Text(
                    '${n.sourceType.toUpperCase()}'
                    '${n.subject != null ? ' · ${n.subject}' : ''}'
                    '${n.extractionStatus == 'failed' ? ' · Retry AI' : ''}',
                  ),
                  trailing: n.extractionStatus == 'failed'
                      ? Icon(Icons.error_outline, color: theme.colorScheme.error)
                      : const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => NoteDetailScreen(noteId: n.id),
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
