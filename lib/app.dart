import 'package:flutter/material.dart';
import 'routes/route_generator.dart';
import 'core/theme/app_theme.dart';

class SmartPollinationApp extends StatelessWidget {
  const SmartPollinationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Pollination Assistant',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      onGenerateRoute: RouteGenerator.generateRoute,
      initialRoute: "/",
    );
  }
}
