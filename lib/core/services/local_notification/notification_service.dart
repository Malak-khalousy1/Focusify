import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    print("🛠️ [NotificationService] Initializing...");
    tz.initializeTimeZones();

    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );

    await _notifications.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (details) {
        print("🔔 Notification Clicked");
      },
    );

    const androidDetails = AndroidNotificationDetails(
      'pomodoro_channel_id',
      'Pomodoro Notifications',
      channelDescription: 'Pomodoro Timer Notifications',
      importance: Importance.max,
      priority: Priority.high,
    );

    await _notifications.show(
      id: 999,
      title: 'Alarm Activated ⏳',
      body: 'The app is now ready to schedule your notifications',
      notificationDetails: const NotificationDetails(android: androidDetails),
    );

    print(
      "✅ [NotificationService] Immediate notification sent to create channel",
    );
  }

  static Future<void> cancelAll() async {
    print(
      "🗑️ [NotificationService] Attempting to cancel all notifications...",
    );
    await _notifications.cancelAll();
    print("✅ [NotificationService] Notifications cancelled successfully");
  }

  static Future<void> scheduleNotification(
    int seconds,
    String title,
    String body,
  ) async {
    print("⏳ [NotificationService] Scheduling request for $seconds seconds");

    if (seconds <= 0) return;

    try {
      final now = DateTime.now();
      final scheduledDateTime = now.add(Duration(seconds: seconds));

      final tzScheduledTime = tz.TZDateTime.from(scheduledDateTime, tz.local);

      print("⏰ [NotificationService] Local device time now: $now");

      print(
        "⏰ [NotificationService] Target notification time: $scheduledDateTime",
      );

      await _notifications.zonedSchedule(
        id: 101,
        title: title,
        body: body,
        scheduledDate: tzScheduledTime,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'pomodoro_channel_id',
            'Pomodoro Notifications',
            importance: Importance.max,
            priority: Priority.max,
            fullScreenIntent: true,
            styleInformation: BigTextStyleInformation(''),

            category: AndroidNotificationCategory.alarm,
            audioAttributesUsage: AudioAttributesUsage.alarm,
          ),
          iOS: DarwinNotificationDetails(),
        ),

        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );

      print("🚀 [NotificationService] Scheduled successfully in the OS");
    } catch (e) {
      print("❌ [NotificationService] Scheduling error: $e");
    }
  }
}
