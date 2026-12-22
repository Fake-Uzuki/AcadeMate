import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import 'deck_detail_screen.dart';
import 'flashcard_review_screen.dart';
import 'flashcards_providers.dart';

class DecksTab extends ConsumerWidget {
  const DecksTab({super.key});

  Future<void> _showDeckDialog(
    BuildContext context,
    WidgetRef ref, {
    LocalDeck? existing,
  }) async {
    final titleController = TextEditingController(text: existing?.title ?? '');
    final subjectController =
        TextEditingController(text: existing?.subject ?? '');
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null ? 'New Deck' : 'Edit Deck'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Deck Title'),
            ),
            const SizedBox(height: 12),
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
            child: const Text('Save'),
          ),
        ],
      ),
    );
    final title = titleController.text;
    final subject = subjectController.text;
    titleController.dispose();
    subjectController.dispose();

    if (saved != true || title.trim().isEmpty) return;

    await ref.read(flashcardsRepositoryProvider)?.saveDeck(
          id: existing?.id,
          title: title,
          subject: subject,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final decks = ref.watch(decksProvider).asData?.value ?? const [];
    final allCards = ref.watch(allFlashcardsProvider).asData?.value ?? const [];
    final nowIso = DateTime.now().toUtc().toIso8601String();

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showDeckDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Deck'),
      ),
      body: decks.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No flashcard decks yet. Create one manually or generate from AI Notes!',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              itemCount: decks.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                final deck = decks[i];
                final deckCards =
                    allCards.where((c) => c.deckId == deck.id).toList();
                final dueCount = deckCards
                    .where((c) => c.dueAt.compareTo(nowIso) <= 0)
                    .length;

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        deck.title.isNotEmpty
                            ? deck.title[0].toUpperCase()
                            : 'D',
                      ),
                    ),
                    title: Text(deck.title),
                    subtitle: Text(
                      '${deckCards.length} cards · $dueCount due'
                      '${deck.subject != null ? ' · ${deck.subject}' : ''}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (dueCount > 0)
                          FilledButton.tonal(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => FlashcardReviewScreen(
                                  deckId: deck.id,
                                  deckTitle: deck.title,
                                ),
                              ),
                            ),
                            child: const Text('Study'),
                          ),
                        PopupMenuButton<String>(
                          onSelected: (action) async {
                            final repo = ref.read(flashcardsRepositoryProvider);
                            if (repo == null) return;
                            if (action == 'edit') {
                              await _showDeckDialog(
                                context,
                                ref,
                                existing: deck,
                              );
                            } else if (action == 'duplicate') {
                              await repo.duplicateDeck(deck.id);
                            } else if (action == 'delete') {
                              await repo.softDeleteDeck(deck.id);
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(value: 'edit', child: Text('Edit')),
                            PopupMenuItem(
                              value: 'duplicate',
                              child: Text('Duplicate'),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete'),
                            ),
                          ],
                        ),
                      ],
                    ),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => DeckDetailScreen(deckId: deck.id),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
