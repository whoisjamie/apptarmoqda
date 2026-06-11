import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

abstract final class AppLogger {
  static const redactedValue = '<redacted>';

  static const _sensitiveKeyParts = [
    'access',
    'authorization',
    'birthday',
    'deviceid',
    'email',
    'first',
    'firstname',
    'last',
    'lastname',
    'otp',
    'password',
    'phone',
    'refresh',
    'token',
    'username',
  ];

  static void debug(
    String message, {
    Map<String, Object?> fields = const {},
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!kDebugMode) {
      return;
    }

    developer.log(
      fields.isEmpty ? message : '$message ${_formatFields(fields)}',
      name: 'TARMOQDA',
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void warning(
    String message, {
    Map<String, Object?> fields = const {},
    Object? error,
    StackTrace? stackTrace,
  }) {
    debug(
      '[warning] $message',
      fields: fields,
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void error(
    String message, {
    Map<String, Object?> fields = const {},
    Object? error,
    StackTrace? stackTrace,
  }) {
    debug(
      '[error] $message',
      fields: fields,
      error: error,
      stackTrace: stackTrace,
    );
  }

  static Object? sanitizeForLog(Object? value, {String? key, int depth = 0}) {
    if (key != null && _isSensitiveKey(key)) {
      return redactedValue;
    }
    if (value == null || value is num || value is bool) {
      return value;
    }
    if (value is String) {
      return value.length > 140 ? '${value.substring(0, 140)}...' : value;
    }
    if (depth >= 3) {
      return value.runtimeType.toString();
    }
    if (value is Map) {
      return value.map<String, Object?>((key, item) {
        final stringKey = key.toString();
        return MapEntry(
          stringKey,
          sanitizeForLog(item, key: stringKey, depth: depth + 1),
        );
      });
    }
    if (value is Iterable) {
      return value
          .take(12)
          .map((item) => sanitizeForLog(item, depth: depth + 1))
          .toList();
    }

    return value.toString();
  }

  static Object? shapeOf(Object? value, {int depth = 0}) {
    if (value == null || value is num || value is bool || value is String) {
      return value.runtimeType.toString();
    }
    if (depth >= 2) {
      return value.runtimeType.toString();
    }
    if (value is Map) {
      return {
        'type': 'map',
        'keys': value.keys.map((key) => key.toString()).toList(),
      };
    }
    if (value is Iterable) {
      return {'type': 'list', 'length': value.length};
    }

    return value.runtimeType.toString();
  }

  static bool _isSensitiveKey(String key) {
    final normalized = key.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '');
    return _sensitiveKeyParts.any(normalized.contains);
  }

  static String _formatFields(Map<String, Object?> fields) {
    final sanitized = sanitizeForLog(fields);
    if (sanitized is! Map) {
      return '';
    }
    return sanitized.entries
        .map((entry) => '${entry.key}=${entry.value}')
        .join(' ');
  }
}
