import 'package:flutter/material.dart';
import '../screens/auth/login_page.dart';
import '../screens/dashboard/dashboard_page.dart';
import '../screens/splash_screen.dart';
class AppRoutes {
AppRoutes._();
static const String splash = '/splash';
static const String login = '/login';
static const String dashboard = '/dashboard';

static Map<String, WidgetBuilder> get routes => {
splash: (context) => const SplashScreen(),
login: (context) => const LoginPage(),
dashboard: (context) => const DashboardPage(),
};
}