import 'package:calathea/features/scheme_detail/domain/scheme_detail.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('SchemeDetail.fromJson maps snake_case meta and the data array', () {
    final detail = SchemeDetail.fromJson(const {
      'meta': {
        'fund_house': 'Aditya Birla Sun Life Mutual Fund',
        'scheme_type': 'Open Ended Schemes',
        'scheme_category': 'Debt Scheme - Banking and PSU Fund',
        'scheme_code': 119551,
        'scheme_name':
            'Aditya Birla Sun Life Banking & PSU Debt Fund  - DIRECT - IDCW',
        'isin_growth': 'INF209KA12Z1',
        'isin_div_reinvestment': 'INF209KA13Z9',
      },
      'data': [
        {'date': '01-07-2026', 'nav': '106.64510'},
        {'date': '30-06-2026', 'nav': '106.62250'},
      ],
    });

    expect(detail.meta.fundHouse, 'Aditya Birla Sun Life Mutual Fund');
    expect(detail.meta.schemeType, 'Open Ended Schemes');
    expect(detail.meta.schemeCategory, 'Debt Scheme - Banking and PSU Fund');
    expect(detail.meta.schemeCode, 119551);
    expect(detail.meta.isinGrowth, 'INF209KA12Z1');
    expect(detail.data, hasLength(2));
    expect(detail.data.first.date, '01-07-2026');
    expect(detail.data.first.nav, '106.64510');
  });

  test('SchemeDetail.fromJson tolerates null ISIN fields', () {
    final detail = SchemeDetail.fromJson(const {
      'meta': {
        'fund_house': 'Test Fund House',
        'scheme_type': 'Open Ended Schemes',
        'scheme_category': 'Equity',
        'scheme_code': 1,
        'scheme_name': 'Test Scheme',
        'isin_growth': null,
        'isin_div_reinvestment': null,
      },
      'data': <Map<String, dynamic>>[],
    });

    expect(detail.meta.isinGrowth, isNull);
    expect(detail.data, isEmpty);
  });
}
