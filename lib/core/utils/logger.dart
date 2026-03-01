import 'dart:developer' as dev;
import 'package:flutter/foundation.dart';

enum LogLevel { debug, info, warn, error }

class AppLogger {
  AppLogger._();

  static bool enabled = kDebugMode; // automatically off in release builds

  static void d(String message, {String tag = "APP"}) {
    _log(LogLevel.debug, message, tag: tag);
  }

  static void i(String message, {String tag = "APP"}) {
    _log(LogLevel.info, message, tag: tag);
  }

  static void w(String message, {String tag = "APP"}) {
    _log(LogLevel.warn, message, tag: tag);
  }

  static void e(
    String message, {
    String tag = "APP",
    Object? error,
    StackTrace? stackTrace,
  }) {
    _log(LogLevel.error, message,
        tag: tag, error: error, stackTrace: stackTrace);
  }

  static void _log(
    LogLevel level,
    String message, {
    required String tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!enabled) return;

    final prefix = switch (level) {
      LogLevel.debug => "DEBUG",
      LogLevel.info => "INFO",
      LogLevel.warn => "WARN",
      LogLevel.error => "ERROR",
    };

    dev.log(
      "[$prefix][$tag] $message",
      name: tag,
      error: error,
      stackTrace: stackTrace,
      level: _toDevLogLevel(level),
    );
  }

  static int _toDevLogLevel(LogLevel level) {
    // dart:developer uses integer levels. Keep it simple.
    switch (level) {
      case LogLevel.debug:
        return 500;
      case LogLevel.info:
        return 800;
      case LogLevel.warn:
        return 900;
      case LogLevel.error:
        return 1000;
    }
  }
}
