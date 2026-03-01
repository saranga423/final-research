import 'package:flutter/material.dart';
import 'package:smart_pollination_assistant/routes/app_routes.dart';

import '../features/authentication/presentation/screens/login_screen.dart';
import '../features/authentication/presentation/screens/register_screen.dart';
import '../features/sensor_monitoring/presentation/screens/dashboard_screen.dart';
// If you have a HomeScreen later, import it and use AppRoutes.home.

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home: // "/"
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.login: // "/login" ✅ ADD THIS
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.register: // "/register"
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case AppRoutes.dashboard: // "/dashboard"
        return MaterialPageRoute(builder: (_) => const DashboardScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text("Route not found: ${settings.name}")),
          ),
        );
    }
  }
}
