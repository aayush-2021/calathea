import 'package:calathea/features/auth/domain/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('validateEmail', () {
    test('accepts a well-formed email', () {
      expect(validateEmail('test@calathea.com'), isNull);
    });

    test('rejects an empty value', () {
      expect(validateEmail(''), isNotNull);
    });

    test('rejects a value missing an @', () {
      expect(validateEmail('test.calathea.com'), isNotNull);
    });

    test('rejects a value missing a domain', () {
      expect(validateEmail('test@calathea'), isNotNull);
    });
  });

  group('validatePassword', () {
    test('accepts any non-empty value', () {
      expect(validatePassword('Test@123'), isNull);
    });

    test('rejects an empty value', () {
      expect(validatePassword(''), isNotNull);
    });

    test('rejects null', () {
      expect(validatePassword(null), isNotNull);
    });
  });
}
