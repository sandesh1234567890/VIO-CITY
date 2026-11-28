import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vio_city_clone/core/theme/app_theme.dart';
import 'package:vio_city_clone/core/routes/app_router.dart';
import 'package:vio_city_clone/core/services/local_notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Safe initialization - never crash on startup
  try {
    await LocalNotificationService.init();
  } catch (_) {}
  try {
    await LocalNotificationService.requestPermission();
  } catch (_) {}

  // Global error handler - show error instead of crash
  FlutterError.onError = (FlutterErrorDetails details) {
    debugPrint("APP ERROR: ${details.exception}");
  };

  runApp(const VIOCityApp());
}

class VIOCityApp extends StatelessWidget {
  const VIOCityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'VIO CITY',
      debugShowCheckedModeBanner: false,
      theme: VIOTheme.darkTheme,
      routerConfig: AppRouter.router,
    );
  }
}
