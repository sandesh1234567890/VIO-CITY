import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    const AndroidInitializationSettings android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);
    _initialized = true;
  }

  static Future<bool> requestPermission() async {
    if (Platform.isAndroid) {
      if (await Permission.notification.isGranted) return true;
      final status = await Permission.notification.request();
      return status.isGranted;
    }
    return true;
  }

  static Future<void> show({required int id, required String title, required String body, String? rideId}) async {
    if (!_initialized) await init();
    const AndroidNotificationDetails android = AndroidNotificationDetails(
      'vio_ride_channel', 'VIO CITY Notifications', channelDescription: 'Ride updates, OTP, captain messages',
      importance: Importance.high, priority: Priority.high, showWhen: true, enableVibration: true, playSound: true,
      icon: '@mipmap/ic_launcher',
    );
    const NotificationDetails details = NotificationDetails(android: android);
    await _plugin.show(id, title, body, details, payload: rideId);
  }

  static Future<void> cancel(int id) async { await _plugin.cancel(id); }
  static Future<void> cancelAll() async { await _plugin.cancelAll(); }
}
