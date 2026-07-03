import 'package:calathea/features/scheme_detail/domain/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('validateInvestAmount', () {
    test('rejects an empty value', () {
      expect(validateInvestAmount(''), isNotNull);
    });

    test('rejects a non-numeric value', () {
      expect(validateInvestAmount('abc'), isNotNull);
    });

    test('rejects an amount below the minimum', () {
      expect(validateInvestAmount('99'), isNotNull);
    });

    test('accepts an amount equal to the minimum', () {
      expect(validateInvestAmount('100'), isNull);
    });

    test('accepts a fractional amount above the minimum', () {
      expect(validateInvestAmount('500.50'), isNull);
    });
  });
}
