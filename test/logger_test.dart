import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/core/utils/logger.dart';

void main() {
  test('AppLogger redacts sensitive values before logging', () {
    final sanitized = AppLogger.sanitizeForLog({
      'access': 'access-token',
      'refreshToken': 'refresh-token',
      'password': 'password123',
      'otp': '123456',
      'phone': '+998901234567',
      'query': {'page': 1, 'search': 'flutter'},
    });

    expect(
      sanitized,
      equals({
        'access': AppLogger.redactedValue,
        'refreshToken': AppLogger.redactedValue,
        'password': AppLogger.redactedValue,
        'otp': AppLogger.redactedValue,
        'phone': AppLogger.redactedValue,
        'query': {'page': 1, 'search': 'flutter'},
      }),
    );
  });

  test('AppLogger reports response shapes without response values', () {
    final shape = AppLogger.shapeOf({
      'ok': true,
      'data': {
        'access': 'secret-token',
        'jobs': [
          {'title': 'Developer'},
        ],
      },
    });

    expect(
      shape,
      equals({
        'type': 'map',
        'keys': ['ok', 'data'],
      }),
    );
  });
}
