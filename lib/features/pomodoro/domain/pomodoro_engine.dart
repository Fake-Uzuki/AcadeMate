import '../../../core/database/app_database.dart';

class PomodoroConfig {
  const PomodoroConfig({
    this.focusSec = 1500,
    this.shortBreakSec = 300,
    this.longBreakSec = 900,
    this.sessionsBeforeLongBreak = 4,
    this.autoStartBreaks = false,
    this.autoStartFocus = false,
  });

  final int focusSec;
  final int shortBreakSec;
  final int longBreakSec;
  final int sessionsBeforeLongBreak;
  final bool autoStartBreaks;
  final bool autoStartFocus;

  factory PomodoroConfig.fromProfile(LocalProfile? profile) {
    if (profile == null) return const PomodoroConfig();
    return PomodoroConfig(
      focusSec: profile.pomodoroFocusSec,
      shortBreakSec: profile.pomodoroShortBreakSec,
      longBreakSec: profile.pomodoroLongBreakSec,
      sessionsBeforeLongBreak: profile.pomodoroSessionsBeforeLongBreak,
      autoStartBreaks: profile.pomodoroAutoStartBreaks,
      autoStartFocus: profile.pomodoroAutoStartFocus,
    );
  }

  int durationFor(String sessionType) => switch (sessionType) {
        'short_break' => shortBreakSec,
        'long_break' => longBreakSec,
        _ => focusSec,
      };
}

/// Computes elapsed seconds using monotonic uptime first (immune to manual
/// wall-clock, NTP, or DST/timezone jumps), falling back to clamped UTC delta
/// only if a device reboot reset the monotonic counter.
int computeElapsedSec(
  ActivePomodoroState state, {
  required int nowMonotonicMs,
  required DateTime nowUtc,
}) {
  if (state.status != 'running') {
    return state.accumulatedElapsedSec.clamp(0, state.plannedDurationSec);
  }

  var deltaSec = 0;
  final startMono = state.segmentStartedMonotonicMs;
  final startUtc = state.segmentStartedUtc == null
      ? null
      : DateTime.tryParse(state.segmentStartedUtc!);
  final remainingPlanned =
      (state.plannedDurationSec - state.accumulatedElapsedSec).clamp(0, state.plannedDurationSec);

  if (startMono != null && nowMonotonicMs >= startMono) {
    deltaSec = (nowMonotonicMs - startMono) ~/ 1000;
  } else if (startUtc != null) {
    // Device reboot detected (monotonic counter reset): safe clamped UTC fallback.
    deltaSec = nowUtc.difference(startUtc).inSeconds.clamp(0, remainingPlanned);
  }

  return (state.accumulatedElapsedSec + deltaSec)
      .clamp(0, state.plannedDurationSec * 2);
}

int computeRemainingSec(
  ActivePomodoroState state, {
  required int nowMonotonicMs,
  required DateTime nowUtc,
}) {
  final elapsed = computeElapsedSec(
    state,
    nowMonotonicMs: nowMonotonicMs,
    nowUtc: nowUtc,
  );
  return (state.plannedDurationSec - elapsed).clamp(0, state.plannedDurationSec);
}

({String nextType, int nextCompletedCycles}) nextSessionAfter({
  required String currentType,
  required int completedFocusCycles,
  required int sessionsBeforeLongBreak,
  required bool focusCompleted,
}) {
  if (currentType == 'focus') {
    final nextCycles = focusCompleted ? completedFocusCycles + 1 : completedFocusCycles;
    if (focusCompleted && nextCycles > 0 && nextCycles % sessionsBeforeLongBreak == 0) {
      return (nextType: 'long_break', nextCompletedCycles: nextCycles);
    }
    return (nextType: 'short_break', nextCompletedCycles: nextCycles);
  }
  return (nextType: 'focus', nextCompletedCycles: completedFocusCycles);
}

String formatCountdown(int totalSeconds) {
  final clamped = totalSeconds < 0 ? 0 : totalSeconds;
  final mins = (clamped ~/ 60).toString().padLeft(2, '0');
  final secs = (clamped % 60).toString().padLeft(2, '0');
  return '$mins:$secs';
}

String sessionTypeLabel(String type) => switch (type) {
      'short_break' => 'Short Break',
      'long_break' => 'Long Break',
      _ => 'Focus',
    };
