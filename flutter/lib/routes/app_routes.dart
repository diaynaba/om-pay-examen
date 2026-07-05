import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/login_screen.dart';
import '../screens/pin_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/payment_screen.dart';
import '../screens/transfer_screen.dart';
import '../screens/history_screen.dart';
import '../screens/settings_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const SplashScreen(),
    '/onboarding': (context) => const OnboardingScreen(),
    '/login': (context) => const LoginScreen(),
    '/pin': (context) => const PinScreen(),
    '/dashboard': (context) => const DashboardScreen(),
    '/payment': (context) => const PaymentScreen(),
    '/transfer': (context) => const TransferScreen(),
    '/history': (context) => const HistoryScreen(),
    '/settings': (context) => const SettingsScreen(),
  };
}
