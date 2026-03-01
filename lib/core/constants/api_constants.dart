import 'package:flutter/foundation.dart';

class ApiConstants {
  ApiConstants._();

  static String get baseUrl {
    // Flutter Web
    if (kIsWeb) return "http://localhost:8000";

    // Android emulator uses special host
    // (works only on Android emulator)
    return "http://10.0.2.2:8000";
  }

  static const String login = "/auth/login";
  static const String register = "/auth/register";

  static const int connectTimeout = 30000; // 30s (increase a bit)
  static const int receiveTimeout = 30000;

  static const String contentType = "application/json";

  static String? get mqttBroker => null;
}
