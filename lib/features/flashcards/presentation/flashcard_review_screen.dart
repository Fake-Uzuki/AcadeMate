import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../domain/sm2_scheduler.dart';
import 'flashcards_providers.dart';

class FlashcardReviewScreen extends ConsumerStatefulWidget {
  const FlashcardReviewScreen({
    super.key,
    required this.deckId,
    required this.deckTitle,
  });

  final String deckId;
  final String deckTitle;

  @override
  ConsumerState<FlashcardReviewScreen> createState() =>
      _FlashcardReviewScreenState();
}

class _FlashcardReviewScreenState extends ConsumerState<FlashcardReviewScreen> {
  List<LocalFlashcard>? _queue;
  int _index = 0;
  bool _showAnswer = false;
  bool _showHint = false;
  int _reviewedCount = 0;
  DateTime _cardShownAt = DateTime.now().toUtc();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final repo = ref.read(flashcardsRepositoryProvider);
      if (repo == null) return;
      final due = await repo.getDueCardsInDeck(widget.deckId);
      if (mounted) {
        setState(() {
          _queue = List.of(due);
          _cardShownAt = DateTime.now().toUtc();
        });
      }
    });
  }

  Future<void> _rate(LocalFlashcard card, Sm2Rating rating) async {
    final repo = ref.read(flashcardsRepositoryProvider);
    if (repo == null) return;
    final elapsedMs =
        DateTime.now().toUtc().difference(_cardShownAt).inMilliseconds;
    await repo.reviewCard(
      card: card,
      rating: rating,
      responseTimeMs: elapsedMs < 0 ? 0 : elapsedMs,
    );
    if (!mounted) return;
    setState(() {
      _reviewedCount++;
      _index++;
      _showAnswer = false;
      _showHint = false;
      _cardShownAt = DateTime.now().toUtc();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final queue = _queue;

    return Scaffold(
      appBar: AppBar(title: Text('Review: ${widget.deckTitle}')),
      body: queue == null
          ? const Center(child: CircularProgressIndicator())
          : _index >= queue.length
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.celebration_rounded,
                          size: 64,
                          color: theme.colorScheme.secondary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          queue.isEmpty
                              ? 'No cards due right now!'
                              : 'Session complete!',
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 6),
                        Text('Reviewed $_reviewedCount card(s).'),
                        const SizedBox(height: 20),
                        FilledButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Done'),
                        ),
                      ],
                    ),
                  ),
                )
              : _buildCardView(context, queue[_index], queue.length),
    );
  }

  Widget _buildCardView(BuildContext context, LocalFlashcard card, int total) {
    final theme = Theme.of(context);
    final sm2 = Sm2State.fromCard(card);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LinearProgressIndicator(value: (_index + 1) / total),
          const SizedBox(height: 6),
          Text(
            'Card ${_index + 1} of $total',
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _showAnswer = !_showAnswer),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _showAnswer ? 'ANSWER' : 'QUESTION',
                            style: theme.textTheme.labelSmall?.copyWith(
                              letterSpacing: 1.5,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _showAnswer ? card.backText : card.frontText,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.headlineSmall,
                          ),
                          if (!_showAnswer &&
                              card.hint != null &&
                              card.hint!.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            if (_showHint)
                              Text(
                                'Hint: ${card.hint!}',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                              )
                            else
                              TextButton.icon(
                                onPressed: () =>
                                    setState(() => _showHint = true),
                                icon: const Icon(Icons.lightbulb_outline, size: 18),
                                label: const Text('Show Hint'),
                              ),
                          ],
                          if (!_showAnswer) ...[
                            const SizedBox(height: 24),
                            Text(
                              'Tap card to reveal answer',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.outline,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (!_showAnswer)
            FilledButton(
              onPressed: () => setState(() => _showAnswer = true),
              child: const Text('Show Answer'),
            )
          else
            Row(
              children: [
                _RatingButton(
                  label: 'Again',
                  interval: Sm2Scheduler.previewIntervalLabel(sm2, Sm2Rating.again),
                  color: Colors.red,
                  onTap: () => _rate(card, Sm2Rating.again),
                ),
                const SizedBox(width: 6),
                _RatingButton(
                  label: 'Hard',
                  interval: Sm2Scheduler.previewIntervalLabel(sm2, Sm2Rating.hard),
                  color: Colors.orange,
                  onTap: () => _rate(card, Sm2Rating.hard),
                ),
                const SizedBox(width: 6),
                _RatingButton(
                  label: 'Good',
                  interval: Sm2Scheduler.previewIntervalLabel(sm2, Sm2Rating.good),
                  color: Colors.green,
                  onTap: () => _rate(card, Sm2Rating.good),
                ),
                const SizedBox(width: 6),
                _RatingButton(
                  label: 'Easy',
                  interval: Sm2Scheduler.previewIntervalLabel(sm2, Sm2Rating.easy),
                  color: Colors.blue,
                  onTap: () => _rate(card, Sm2Rating.easy),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _RatingButton extends StatelessWidget {
  const _RatingButton({
    required this.label,
    required this.interval,
    required this.color,
    required this.onTap,
  });

  final String label;
  final String interval;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 10),
          minimumSize: const Size.fromHeight(52),
        ),
        onPressed: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: const TextStyle(fontSize: 12)),
            Text(
              interval,
              style: const TextStyle(fontSize: 10, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
