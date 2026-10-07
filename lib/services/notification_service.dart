import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_init;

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
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    
    await _localNotifications.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: (details) {
        debugPrint('Notification tapped: ${details.payload}');
      },
    );

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidImplementation = _localNotifications.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await androidImplementation?.requestNotificationsPermission();
    }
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
