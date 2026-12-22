import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Local notification wrapper for Pomodoro completion alerts and Habit reminders.
///
/// Safely degrades to a no-op on Web or test environments where native channels
/// are unavailable.
class NotificationService {
  NotificationService({FlutterLocalNotificationsPlugin? plugin})
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  static const int pomodoroCompletionId = 900001;

  Future<void> initialize() async {
    if (_initialized || kIsWeb) return;
    try {
      tz_data.initializeTimeZones();
      const android = AndroidInitializationSettings('@mipmap/ic_launcher');
      const darwin = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: android,
          iOS: darwin,
          macOS: darwin,
        ),
      );
      _initialized = true;
    } catch (_) {
      // Non-fatal in headless/unsupported environments.
    }
  }

  Future<void> requestPermissions() async {
    if (!_initialized || kIsWeb) return;
    try {
      await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
      await _plugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(alert: true, badge: true, sound: true);
    } catch (_) {}
  }

  Future<void> schedulePomodoroCompletion({
    required DateTime triggerAtUtc,
    required String title,
    required String body,
  }) async {
    if (!_initialized || kIsWeb) return;
    if (!triggerAtUtc.isAfter(DateTime.now().toUtc())) return;

    try {
      final scheduled = tz.TZDateTime.from(triggerAtUtc, tz.UTC);
      await _plugin.zonedSchedule(
        id: pomodoroCompletionId,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'academate_pomodoro',
            'Pomodoro Timer',
            channelDescription: 'Focus and break completion alerts',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(presentAlert: true, presentSound: true),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    } catch (_) {}
  }

  Future<void> cancelPomodoroCompletion() async {
    if (!_initialized || kIsWeb) return;
    try {
      await _plugin.cancel(id: pomodoroCompletionId);
    } catch (_) {}
  }

  Future<void> scheduleHabitReminder({
    required int notificationId,
    required DateTime triggerAtUtc,
    required String habitName,
  }) async {
    if (!_initialized || kIsWeb) return;
    if (!triggerAtUtc.isAfter(DateTime.now().toUtc())) return;

    try {
      final scheduled = tz.TZDateTime.from(triggerAtUtc, tz.UTC);
      await _plugin.zonedSchedule(
        id: notificationId,
        title: 'Habit Reminder',
        body: habitName,
        scheduledDate: scheduled,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'academate_habits',
            'Habit Reminders',
            channelDescription: 'Daily reminders for scheduled habits',
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
          ),
          iOS: DarwinNotificationDetails(presentAlert: true, presentSound: true),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    } catch (_) {}
  }

  Future<void> cancel(int notificationId) async {
    if (!_initialized || kIsWeb) return;
    try {
      await _plugin.cancel(id: notificationId);
    } catch (_) {}
  }

  Future<void> cancelAll() async {
    if (!_initialized || kIsWeb) return;
    try {
      await _plugin.cancelAll();
    } catch (_) {}
  }
}
