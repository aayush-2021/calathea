import 'package:calathea/features/scheme_list/domain/mutual_fund_scheme.dart';
import 'package:calathea/features/scheme_list/domain/scheme_search.dart';
import 'package:flutter_test/flutter_test.dart';

MutualFundScheme _scheme(int code, String name) =>
    MutualFundScheme(schemeCode: code, schemeName: name);

void main() {
  final schemes = [
    _scheme(1, 'Aditya Birla Sun Life Banking & PSU Debt Fund'),
    _scheme(2, 'HDFC Balanced Advantage Fund'),
    _scheme(3, 'SBI Bluechip Fund'),
    _scheme(4, 'ICICI Prudential Banking and Financial Services Fund'),
  ];

  group('filterSchemesByName', () {
    test('returns every scheme for an empty query', () {
      expect(filterSchemesByName(schemes, ''), schemes);
    });

    test('matches case-insensitively on a substring', () {
      final result = filterSchemesByName(schemes, 'banking');
      expect(result.map((s) => s.schemeCode), containsAll([1, 4]));
      expect(result.length, 2);
    });

    test('trims surrounding whitespace before matching', () {
      final result = filterSchemesByName(schemes, '  bluechip  ');
      expect(result.single.schemeCode, 3);
    });

    test('returns an empty list when nothing matches', () {
      expect(filterSchemesByName(schemes, 'nonexistent fund'), isEmpty);
    });
  });
}
