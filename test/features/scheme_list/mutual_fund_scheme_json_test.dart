import 'package:calathea/features/scheme_list/domain/mutual_fund_scheme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('MutualFundScheme.fromJson parses a GET /mf item', () {
    final scheme = MutualFundScheme.fromJson(const {
      'schemeCode': 100027,
      'schemeName': 'Grindlays Super Saver Income Fund-GSSIF-Growth',
      'isinGrowth': null,
      'isinDivReinvestment': null,
    });

    expect(scheme.schemeCode, 100027);
    expect(scheme.schemeName, 'Grindlays Super Saver Income Fund-GSSIF-Growth');
    expect(scheme.isinGrowth, isNull);
    expect(scheme.isinDivReinvestment, isNull);
  });

  test('MutualFundScheme.fromJson parses populated ISIN fields', () {
    final scheme = MutualFundScheme.fromJson(const {
      'schemeCode': 119551,
      'schemeName': 'Aditya Birla Sun Life Banking & PSU Debt Fund',
      'isinGrowth': 'INF209KA12Z1',
      'isinDivReinvestment': 'INF209KA13Z9',
    });

    expect(scheme.isinGrowth, 'INF209KA12Z1');
    expect(scheme.isinDivReinvestment, 'INF209KA13Z9');
  });
}
