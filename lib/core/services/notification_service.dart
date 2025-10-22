import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  // ✅ تهيئة الإشعارات + timezone
  static Future<void> init() async {
    tz_data.initializeTimeZones(); // ⚠️ ضروري جدًّا

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initializationSettings =
        InitializationSettings(android: androidSettings);

    await _notifications.initialize(initializationSettings);
  }

  // ✅ جدولة تذكير يومي للمصروفات عند 9:00 PM
  static Future<void> scheduleExpenseReminder() async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'expense_reminder_channel_id',
      'Expense Reminders',
      channelDescription: 'Reminders to record your expenses',
      importance: Importance.max,
      priority: Priority.high,
    );
    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    // ✅ حساب الوقت الصحيح (إذا مر 9 PM، نذهب للغد)
    final now = tz.TZDateTime.now(tz.local);
    final scheduledTime = tz.TZDateTime(tz.local, now.year, now.month, now.day, 21, 0);

    // إذا كان الوقت قد مر اليوم، نضيف يومًا
    final time = scheduledTime.isBefore(now)
        ? scheduledTime.add(const Duration(days: 1))
        : scheduledTime;

    await _notifications.zonedSchedule(
      0,
      'تذكير تسجيل المصروفات',
      'لا تنسَ تسجيل مصروفاتك اليوم 💰',
      time,
      platformChannelSpecifics,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time, // ✅ هذا يجعله يوميًا!
    );
  }

  // ✅ جدولة تذكير يومي للعادات عند 8:00 AM
  static Future<void> scheduleHabitReminder() async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'habit_reminder_channel_id',
      'Habit Reminders',
      channelDescription: 'Reminders to do your habits',
      importance: Importance.max,
      priority: Priority.high,
    );
    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    final now = tz.TZDateTime.now(tz.local);
    final scheduledTime = tz.TZDateTime(tz.local, now.year, now.month, now.day, 8, 0);
    final time = scheduledTime.isBefore(now)
        ? scheduledTime.add(const Duration(days: 1))
        : scheduledTime;

    await _notifications.zonedSchedule(
      1,
      'تذكير العادة',
      'لا تنسَ ممارسة عاداتك اليوم 📖',
      time,
      platformChannelSpecifics,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time, // ✅ يومي!
    );
  }
}