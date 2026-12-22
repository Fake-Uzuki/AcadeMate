import 'package:flutter/services.dart';

/// Abstraction over wall-clock and monotonic uptime clocks.
///
/// Monotonic time prevents manual clock changes, NTP jumps, or DST shifts from
/// distorting an active Pomodoro countdown.
abstract class MonotonicClock {
  /// Current UTC wall-clock timestamp.
  DateTime nowUtc();

  /// Monotonic elapsed milliseconds (never goes backwards within a boot cycle).
  Future<int> elapsedRealtimeMs();
}

/// Default implementation that queries native device uptime on Android/iOS via
/// MethodChannel when available, falling back to an in-process [Stopwatch].
class SystemMonotonicClock implements MonotonicClock {
  SystemMonotonicClock();

  static const MethodChannel _channel = MethodChannel('com.academate/clock');
  static final Stopwatch _fallbackStopwatch = Stopwatch()..start();

  @override
  DateTime nowUtc() => DateTime.now().toUtc();

  @override
  Future<int> elapsedRealtimeMs() async {
    try {
      final result = await _channel.invokeMethod<int>('elapsedRealtimeMs');
      if (result != null && result >= 0) return result;
    } on MissingPluginException {
      // Fallback when platform channel is not registered (e.g. web, tests).
    } on PlatformException {
      // Fallback gracefully if platform clock call fails.
    }
    return _fallbackStopwatch.elapsedMilliseconds;
  }
}

/// Controllable fake clock for deterministic Pomodoro unit tests.
class FakeMonotonicClock implements MonotonicClock {
  FakeMonotonicClock({
    DateTime? initialUtc,
    int initialMonotonicMs = 10000,
  })  : _utc = (initialUtc ?? DateTime.utc(2026, 12, 22, 9, 0)),
        _monotonicMs = initialMonotonicMs;

  DateTime _utc;
  int _monotonicMs;

  void advance(Duration duration) {
    _utc = _utc.add(duration);
    _monotonicMs += duration.inMilliseconds;
  }

  /// Simulates manual phone clock change without changing monotonic uptime.
  void shiftWallClock(Duration delta) {
    _utc = _utc.add(delta);
  }

  /// Simulates device reboot where monotonic uptime resets near 0.
  void simulateReboot({required Duration offlineDuration}) {
    _utc = _utc.add(offlineDuration);
    _monotonicMs = 500;
  }

  @override
  DateTime nowUtc() => _utc;

  @override
  Future<int> elapsedRealtimeMs() async => _monotonicMs;
}
