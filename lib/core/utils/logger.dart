import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

abstract final class AppLogger {
  static void debug(String message, {Object? error, StackTrace? stackTrace}) {
    if (!kDebugMode) {
      return;
    }

    developer.log(
      message,
      name: 'TARMOQDA',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
