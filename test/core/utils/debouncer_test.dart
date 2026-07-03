import 'package:calathea/core/utils/debouncer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Debouncer', () {
    test('fires the callback once after the delay elapses', () async {
      final debouncer = Debouncer(delay: const Duration(milliseconds: 50));
      var callCount = 0;

      debouncer.run(() => callCount++);
      await Future<void>.delayed(const Duration(milliseconds: 100));

      expect(callCount, 1);
    });

    test('cancels a pending call when a new one arrives first', () async {
      final debouncer = Debouncer(delay: const Duration(milliseconds: 50));
      var callCount = 0;

      debouncer.run(() => callCount++);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      debouncer.run(() => callCount++);
      await Future<void>.delayed(const Duration(milliseconds: 100));

      // Only the second call should have fired; the first was cancelled
      // before its own delay elapsed.
      expect(callCount, 1);
    });
  });
}
