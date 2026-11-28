import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vio_city_clone/features/onboarding/splash_screen.dart';
import 'package:vio_city_clone/features/onboarding/welcome_screen.dart';
import 'package:vio_city_clone/features/auth/user_login_screen.dart';
import 'package:vio_city_clone/features/auth/user_signup_screen.dart';
import 'package:vio_city_clone/features/auth/captain_login_screen.dart';
import 'package:vio_city_clone/features/auth/captain_signup_screen.dart';
import 'package:vio_city_clone/features/home/home_screen.dart';
import 'package:vio_city_clone/features/home/nnotifications_screen.dart';
import 'package:vio_city_clone/features/captain/home/captain_home_screen.dart';
import 'package:vio_city_clone/features/captain/ride/captain_ride_screen.dart';
import 'package:vio_city_clone/features/ride/ride_tracking_screen.dart';
import 'package:vio_city_clone/features/history/ride_history_screen.dart';
import 'package:vio_city_clone/features/captain/history/captain_history_screen.dart';
import 'package:vio_city_clone/features/learn/learn_screen.dart';

final RouteObserver<ModalRoute<void>> appRouteObserver = RouteObserver<ModalRoute<void>>();

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    observers: [appRouteObserver],
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/welcome', builder: (context, state) => const WelcomeScreen()),
      GoRoute(path: '/user/login', builder: (context, state) => const UserLoginScreen()),
      GoRoute(path: '/user/signup', builder: (context, state) => const UserSignupScreen()),
      GoRoute(path: '/captain/login', builder: (context, state) => const CaptainLoginScreen()),
      GoRoute(path: '/captain/signup', builder: (context, state) => const CaptainSignupScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(path: '/captain/home', builder: (context, state) => const CaptainHomeScreen()),
      GoRoute(
        path: '/captain/ride',
        builder: (context, state) {
          final rideId = state.uri.queryParameters['rideId'] ?? '';
          return CaptainRideScreen(rideId: rideId);
        },
      ),
      GoRoute(
        path: '/ride/tracking',
        builder: (context, state) {
          final rideId = state.uri.queryParameters['rideId'] ?? '';
          final otp = state.uri.queryParameters['otp'] ?? '';
          return RideTrackingScreen(rideId: rideId, otp: otp);
        },
      ),
      GoRoute(path: '/learn', builder: (context, state) => const LearnScreen()),
      GoRoute(path: '/history', builder: (context, state) => const RideHistoryScreen()),
      GoRoute(path: '/captain/history', builder: (context, state) => const CaptainHistoryScreen()),
      GoRoute(
        path: '/notifications',
        builder: (context, state) {
          final recipientId = state.uri.queryParameters['recipientId'] ?? '';
          final recipientModel = state.uri.queryParameters['recipientModel'] ?? 'user';
          return NotificationScreen(recipientId: recipientId, recipientModel: recipientModel);
        },
      ),
    ],
  );
}
