import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import 'flashcard_review_screen.dart';
import 'flashcards_providers.dart';

class DeckDetailScreen extends ConsumerWidget {
  const DeckDetailScreen({super.key, required this.deckId});

  final String deckId;

  Future<void> _showCardDialog(
    BuildContext context,
    WidgetRef ref, {
    LocalFlashcard? existing,
  }) async {
    final frontController =
        TextEditingController(text: existing?.frontText ?? '');
    final backController = TextEditingController(text: existing?.backText ?? '');
    final hintController = TextEditingController(text: existing?.hint ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null ? 'Add Flashcard' : 'Edit Flashcard'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: frontController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Front (Question)'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: backController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Back (Answer)'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: hintController,
                decoration: const InputDecoration(labelText: 'Hint (optional)'),
              ),
            ],
          ),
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

    final front = frontController.text;
    final back = backController.text;
    final hint = hintController.text;
    frontController.dispose();
    backController.dispose();
    hintController.dispose();

    if (saved != true || front.trim().isEmpty || back.trim().isEmpty) return;

    await ref.read(flashcardsRepositoryProvider)?.saveCard(
          id: existing?.id,
          deckId: deckId,
          frontText: front,
          backText: back,
          hint: hint,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final decks = ref.watch(decksProvider).asData?.value ?? const [];
    final deck = decks.where((d) => d.id == deckId).firstOrNull;
    final allCards = ref.watch(allFlashcardsProvider).asData?.value ?? const [];
    final cards = allCards.where((c) => c.deckId == deckId).toList()
      ..sort((a, b) => a.position.compareTo(b.position));
    final nowIso = DateTime.now().toUtc().toIso8601String();
    final dueCount = cards.where((c) => c.dueAt.compareTo(nowIso) <= 0).length;

    return Scaffold(
      appBar: AppBar(
        title: Text(deck?.title ?? 'Deck'),
        actions: [
          if (deck != null)
            TextButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => FlashcardReviewScreen(
                    deckId: deck.id,
                    deckTitle: deck.title,
                  ),
                ),
              ),
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text('Review ($dueCount)'),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCardDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Add Card'),
      ),
      body: cards.isEmpty
          ? const Center(
              child: Text('No cards yet. Tap + Add Card to create one!'),
            )
          : ReorderableListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              itemCount: cards.length,
              onReorderItem: (oldIndex, newIndex) async {
                final reordered = List<LocalFlashcard>.from(cards);
                final moved = reordered.removeAt(oldIndex);
                reordered.insert(newIndex, moved);
                await ref
                    .read(flashcardsRepositoryProvider)
                    ?.reorderCards(
                      deckId,
                      reordered.map((c) => c.id).toList(),
                    );
              },
              itemBuilder: (ctx, i) {
                final card = cards[i];
                final isDue = card.dueAt.compareTo(nowIso) <= 0;
                return Card(
                  key: ValueKey(card.id),
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.drag_handle),
                    title: Text(card.frontText, maxLines: 2, overflow: TextOverflow.ellipsis),
                    subtitle: Text(
                      '${card.backText} · ${isDue ? 'Due now' : 'Interval ${card.intervalDays}d'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: IconButton(
                      tooltip: 'Delete card',
                      icon: const Icon(Icons.delete_outline, size: 18),
                      onPressed: () => ref
                          .read(flashcardsRepositoryProvider)
                          ?.softDeleteCard(card.id),
                    ),
                    onTap: () => _showCardDialog(context, ref, existing: card),
                  ),
                );
              },
            ),
    );
  }
}
