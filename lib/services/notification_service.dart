import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_init;
import 'package:timezone/timezone.dart' as tz;

class LocalNotification {
  final String title;
  final String body;
  final DateTime scheduledTime;
  final String type;

  LocalNotification({
    required this.title,
    required this.body,
    required this.scheduledTime,
    required this.type,
  });
}

class NotificationService extends ChangeNotifier {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();
  
  LocalNotification? _activeNotification;
  LocalNotification? get activeNotification => _activeNotification;


  Future<void> initialize() async {
    if (kIsWeb) return;
    tz_init.initializeTimeZones();
    
    const androidSettings = AndroidInitializationSettings('ic_notification');
    // Don't prompt on iOS at launch either: requestPermission() asks after
    // the first finished lesson, as on Android.
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    
    // Called before runApp: a failure here must not stop the app opening.
    try {
      await _localNotifications.initialize(
        settings: initSettings,
        onDidReceiveNotificationResponse: (details) {
          debugPrint('Notification tapped: ${details.payload}');
        },
      );
    } catch (e) {
      debugPrint('NotificationService: setup failed, reminders are off: $e');
    }

    // Permission is asked after the first finished lesson (see
    // requestPermission), not on first launch.
  }

  /// Asks for notification permission once (Android 13+/iOS); later calls do
  /// nothing. Returns whether notifications are allowed.
  Future<bool> requestPermission() async {
    if (kIsWeb) return false;
    final android = _localNotifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) return await android.requestNotificationsPermission() ?? false;
    final ios = _localNotifications
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    return await ios?.requestPermissions(alert: true, badge: true, sound: true) ?? false;
  }

  static const _streakReminderId = 4201;

  /// Schedules the streak reminder for [at] (replacing any earlier one).
  Future<void> scheduleStreakReminder({required DateTime at, required String title, required String body}) async {
    if (kIsWeb) return;
    await _localNotifications.cancel(id: _streakReminderId);
    if (!at.isAfter(DateTime.now())) return;
    await _localNotifications.zonedSchedule(
      id: _streakReminderId,
      title: title,
      body: body,
      scheduledDate: tz.TZDateTime.from(at, tz.UTC),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'streak_reminder',
          'Streak reminder',
          channelDescription: 'One evening nudge when you haven\'t studied yet today',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: 'streak_reminder',
    );
  }

  Future<void> cancelStreakReminder() async {
    if (kIsWeb) return;
    await _localNotifications.cancel(id: _streakReminderId);
  }

  Future<void> showRealNotification({
    required String title,
    required String body,
    String? payload,
    String channelId = 'general_alerts',
    String channelName = 'General Alerts',
  }) async {
    if (kIsWeb) return;
    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
    );
    
    const iosDetails = DarwinNotificationDetails();
    
    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
    
    await _localNotifications.show(
      id: DateTime.now().millisecond,
      title: title,
      body: body,
      notificationDetails: details,
      payload: payload,
    );
  }

  void showSimulatedNotification(String title, String body, String type) {
    _activeNotification = LocalNotification(
      title: title,
      body: body,
      scheduledTime: DateTime.now(),
      type: type,
    );
    notifyListeners();

    // Trigger real OS notification as well
    showRealNotification(title: title, body: body, payload: type);

    // Auto-dismiss simulation overlay after 6 seconds
    Timer(const Duration(seconds: 6), () {
      if (_activeNotification != null && 
          _activeNotification!.title == title && 
          _activeNotification!.body == body) {
        dismissActiveNotification();
      }
    });
  }

  void dismissActiveNotification() {
    _activeNotification = null;
    notifyListeners();
  }

}
