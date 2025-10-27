import 'package:flutter_test/flutter_test.dart';
import 'package:interviewtask/core/utils/validators.dart';

void main() {
  group('Validators', () {
    // ---------------- EMAIL ----------------
    test('returns error if email is null or empty', () {
      expect(Validators.validateEmail(null), 'Email required');
      expect(Validators.validateEmail(''), 'Email required');
    });

    test('returns error if email is invalid', () {
      expect(Validators.validateEmail('invalid'), 'Invalid email address');
      expect(Validators.validateEmail('test@domain'), 'Invalid email address');
    });

    test('returns null if email is valid', () {
      expect(Validators.validateEmail('user@example.com'), isNull);
    });

    // ---------------- PASSWORD ----------------
    test('returns error if password is null or empty', () {
      expect(Validators.validatePassword(null), 'Password required');
      expect(Validators.validatePassword(''), 'Password required');
    });

    test('returns error if password < 6 chars', () {
      expect(Validators.validatePassword('123'), 'Password must be at least 6 characters');
    });

    test('returns null if password valid', () {
      expect(Validators.validatePassword('abc123'), isNull);
    });

    // ---------------- NAME ----------------
    test('returns error if name is null or empty', () {
      expect(Validators.validateName(null), 'Name required');
      expect(Validators.validateName(''), 'Name required');
    });

    test('returns error if name has invalid characters', () {
      expect(Validators.validateName('John123'), 'Name must contain only letters');
    });

    test('returns null if name valid', () {
      expect(Validators.validateName('John Doe'), isNull);
    });

    // ---------------- PHONE ----------------
    test('returns error if phone is null or empty', () {
      expect(Validators.validatePhone(null), 'Phone number required');
      expect(Validators.validatePhone(''), 'Phone number required');
    });

    test('returns error if phone invalid', () {
      expect(Validators.validatePhone('12345'), 'Enter a valid 10-digit number');
      expect(Validators.validatePhone('abc1234567'), 'Enter a valid 10-digit number');
    });

    test('returns null if phone valid', () {
      expect(Validators.validatePhone('9876543210'), isNull);
    });
  });
}
