import 'package:calathea/features/scheme_detail/domain/nav_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NavEntry', () {
    test('parsedDate parses the API\'s dd-MM-yyyy format', () {
      const entry = NavEntry(date: '01-07-2026', nav: '106.64510');
      final parsed = entry.parsedDate;

      expect(parsed.day, 1);
      expect(parsed.month, 7);
      expect(parsed.year, 2026);
    });

    test('navValue parses the raw nav string to a double', () {
      const entry = NavEntry(date: '01-07-2026', nav: '106.64510');
      expect(entry.navValue, closeTo(106.64510, 0.00001));
    });
  });
}
