import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:intl/intl.dart';

class LocalNotificationsServices {
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const int insulinNotificationId = 101;
  static const int morningSugarNotificationId = 102;
  static const int eveningSugarNotificationId = 103;

  // Initialize notifications
  static Future<void> init() async {
    tz.initializeTimeZones();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(currentTimeZone));

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: AndroidInitializationSettings("@mipmap/ic_launcher"),
          iOS: DarwinInitializationSettings(),
        );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // Create Android channel
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'reminders_channel',
      'Health Reminders',
      description: 'Reminders for insulin and sugar checks',
      importance: Importance.max,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  // Permission check
  static Future<bool> _requestPermission() async {
    final androidImplementation = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    final bool? granted = await androidImplementation
        ?.requestNotificationsPermission();
    return granted ?? false;
  }

  static Future<void> _requestExactAlarmPermission() async {
    final androidImplementation = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidImplementation?.requestExactAlarmsPermission();
  }

  // Cancel notifications by ID
  static Future<void> cancelNotification(int id) async {
    await flutterLocalNotificationsPlugin.cancel(id);
  }

  // Helper to parse time string (e.g., "08:00 AM") to tz.TZDateTime
  static tz.TZDateTime _nextInstanceOfTime(String timeStr) {
    final DateFormat format = DateFormat.jm(); // Matches "08:00 AM"
    final DateTime now = DateTime.now();
    final DateTime parsedTime = format.parse(timeStr);

    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      parsedTime.hour,
      parsedTime.minute,
    );

    if (scheduledDate.isBefore(tz.TZDateTime.now(tz.local))) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  // SHOW IMMEDIATE CONFIRMATION
  static Future<void> showImmediateConfirmation(
    String title,
    String body,
  ) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'reminders_channel',
          'Health Reminders',
          importance: Importance.max,
          priority: Priority.high,
        );
    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    await flutterLocalNotificationsPlugin.show(0, title, body, details);
  }

  // SCHEDULE INSULIN REMINDER
  static Future<void> scheduleInsulinReminder(
    String dose,
    String timeStr,
  ) async {
    final bool granted = await _requestPermission();
    if (!granted) return;

    await _requestExactAlarmPermission();

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'reminders_channel',
          'Health Reminders',
          channelDescription: 'Daily insulin dose reminder',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    final scheduledDate = _nextInstanceOfTime(timeStr);

    await flutterLocalNotificationsPlugin.zonedSchedule(
      insulinNotificationId,
      "Insulin Reminder 💉",
      "It's time for your $dose dose.",
      scheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      // DO NOT REMOVE: Required for Android scheduled notifications
    );
  }

  static Future<bool> requestNotificationPermission() async {
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();
    final bool? isGranted = await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    // رجع true لو اتقبل، false لو لا (أو null، هنعاملها زي false)
    return isGranted ?? false;
  }

  static Future<void> showBasicNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    final bool? isGranted = await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    if (isGranted == true) {
    } else {
      requestNotificationPermission();
    }

    NotificationDetails notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        "channel_id",
        "channel_name",
        importance: Importance.high,
        priority: Priority.high,
        channelShowBadge: true,
        enableLights: true,
        enableVibration: true,
        visibility: NotificationVisibility.public,
      ),
    );
    await flutterLocalNotificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails,
      payload: 'Default_Sound',
    );
  }

  // SCHEDULE SUGAR CHECK REMINDERS
  static Future<void> scheduleSugarCheckReminders(
    String morningTime,
    String eveningTime,
  ) async {
    final bool granted = await _requestPermission();
    if (!granted) return;

    await _requestExactAlarmPermission();

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'reminders_channel',
          'Health Reminders',
          channelDescription: 'Daily sugar check reminder',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    // Morning
    await flutterLocalNotificationsPlugin.zonedSchedule(
      morningSugarNotificationId,
      "Sugar Check 🩸",
      "Time for your morning sugar level check.",
      _nextInstanceOfTime(morningTime),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );

    // Evening
    await flutterLocalNotificationsPlugin.zonedSchedule(
      eveningSugarNotificationId,
      "Sugar Check 🩸",
      "Time for your evening sugar level check.",
      _nextInstanceOfTime(eveningTime),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }
}
