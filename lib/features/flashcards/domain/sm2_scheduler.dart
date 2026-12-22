import 'dart:math';

import '../../../core/database/app_database.dart';

enum Sm2Rating { again, hard, good, easy }

class Sm2State {
  const Sm2State({
    required this.repetitions,
    required this.lapses,
    required this.easeFactor,
    required this.intervalDays,
    required this.learningState,
    required this.dueAt,
  });

  final int repetitions;
  final int lapses;
  final double easeFactor;
  final int intervalDays;
  final String learningState; // new | learning | review | relearning
  final DateTime dueAt;

  factory Sm2State.initial({required DateTime nowUtc}) => Sm2State(
        repetitions: 0,
        lapses: 0,
        easeFactor: 2.50,
        intervalDays: 0,
        learningState: 'new',
        dueAt: nowUtc,
      );

  factory Sm2State.fromCard(LocalFlashcard card) => Sm2State(
        repetitions: card.repetitions,
        lapses: card.lapses,
        easeFactor: card.easeFactor,
        intervalDays: card.intervalDays,
        learningState: card.learningState,
        dueAt: DateTime.tryParse(card.dueAt)?.toUtc() ?? DateTime.now().toUtc(),
      );
}

class Sm2Scheduler {
  const Sm2Scheduler._();

  static const double minEase = 1.30;
  static const double maxEase = 4.00;

  static double _clampEase(double value) {
    final clamped = min(maxEase, max(minEase, value));
    return (clamped * 100).round() / 100.0;
  }

  /// Deterministic SM-2 variant matching the AcadeMate specification:
  /// - `again`: reps=0, lapses+1, ease-0.20 (min 1.30), interval=0, relearning, due=+10m
  /// - `hard`: ease-0.15; if reps==0 -> interval=1, reps=1, learning, due=+12h;
  ///           else interval=max(1, round(interval*1.2)), reps+1, review, due=+interval days
  /// - `good`: ease unchanged; interval=(reps==0?1 : reps==1?6 : round(interval*ease)),
  ///           reps+1, review, due=+interval days
  /// - `easy`: ease+0.15 (max 4.00); interval=(reps==0?4 : round(interval*ease*1.3)),
  ///           reps+1, review, due=+interval days
  static Sm2State review(
    Sm2State current,
    Sm2Rating rating, {
    required DateTime nowUtc,
  }) {
    final utcNow = nowUtc.toUtc();
    switch (rating) {
      case Sm2Rating.again:
        return Sm2State(
          repetitions: 0,
          lapses: current.lapses + 1,
          easeFactor: _clampEase(current.easeFactor - 0.20),
          intervalDays: 0,
          learningState: 'relearning',
          dueAt: utcNow.add(const Duration(minutes: 10)),
        );

      case Sm2Rating.hard:
        final nextEase = _clampEase(current.easeFactor - 0.15);
        if (current.repetitions == 0) {
          return Sm2State(
            repetitions: 1,
            lapses: current.lapses,
            easeFactor: nextEase,
            intervalDays: 1,
            learningState: 'learning',
            dueAt: utcNow.add(const Duration(hours: 12)),
          );
        }
        final nextInterval = max(1, (current.intervalDays * 1.2).round());
        return Sm2State(
          repetitions: current.repetitions + 1,
          lapses: current.lapses,
          easeFactor: nextEase,
          intervalDays: nextInterval,
          learningState: 'review',
          dueAt: utcNow.add(Duration(days: nextInterval)),
        );

      case Sm2Rating.good:
        final nextInterval = current.repetitions == 0
            ? 1
            : (current.repetitions == 1
                ? 6
                : max(1, (current.intervalDays * current.easeFactor).round()));
        return Sm2State(
          repetitions: current.repetitions + 1,
          lapses: current.lapses,
          easeFactor: _clampEase(current.easeFactor),
          intervalDays: nextInterval,
          learningState: 'review',
          dueAt: utcNow.add(Duration(days: nextInterval)),
        );

      case Sm2Rating.easy:
        final nextEase = _clampEase(current.easeFactor + 0.15);
        final nextInterval = current.repetitions == 0
            ? 4
            : max(1, (current.intervalDays * nextEase * 1.3).round());
        return Sm2State(
          repetitions: current.repetitions + 1,
          lapses: current.lapses,
          easeFactor: nextEase,
          intervalDays: nextInterval,
          learningState: 'review',
          dueAt: utcNow.add(Duration(days: nextInterval)),
        );
    }
  }

  static String previewIntervalLabel(Sm2State current, Sm2Rating rating) {
    final anchor = DateTime.utc(2026, 1, 1);
    final next = review(current, rating, nowUtc: anchor);
    final diff = next.dueAt.difference(anchor);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    final days = diff.inDays;
    if (days >= 30 && days % 30 == 0) return '${days ~/ 30}mo';
    return '${days}d';
  }
}
