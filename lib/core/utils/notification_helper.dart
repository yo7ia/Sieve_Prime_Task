import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../core/constants/app_strings.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    const settings = InitializationSettings(android: android, iOS: ios);
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (payload) {},
    );
  }

  Future<void> showNotification({
    required int limit,
    required int primesCount,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      AppStrings.primeChannelId,
      AppStrings.primeChannelName,
      channelDescription: AppStrings.primeChannelDescription,
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentSound: true,
    );

    final details = const NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final body =
        '${AppStrings.foundPrimes} $primesCount ${AppStrings.primesIn} $limit';

    await _plugin.show(
      primesCount.hashCode,
      AppStrings.primeNotificationTitle,
      body,
      details,
      payload: payload,
    );
  }
}
