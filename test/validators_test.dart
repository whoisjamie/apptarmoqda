import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('validates and normalizes Uzbekistan phone numbers', () {
      expect(Validators.normalizeUzbekPhone('90 123 45 67'), '+998901234567');
      expect(Validators.normalizeUzbekPhone('+998901234567'), '+998901234567');
      expect(Validators.isUzbekPhone('90 123 45 67'), isTrue);
      expect(Validators.isUzbekPhone('+998901234567'), isTrue);
      expect(Validators.isUzbekPhone('12345'), isFalse);
    });

    test('validates OTP codes', () {
      expect(Validators.isOtp('123456'), isTrue);
      expect(Validators.isOtp('12345'), isFalse);
      expect(Validators.isOtp('abcdef'), isFalse);
    });

    test('validates username and password rules', () {
      expect(Validators.isUsername('azizkarimov'), isTrue);
      expect(Validators.isUsername('az'), isFalse);
      expect(Validators.isStrongEnoughPassword('password123'), isTrue);
      expect(Validators.isStrongEnoughPassword('short'), isFalse);
      expect(
        Validators.isPasswordConfirmation('password123', 'password123'),
        isTrue,
      );
      expect(
        Validators.isPasswordConfirmation('password123', 'password321'),
        isFalse,
      );
    });
  });
}
