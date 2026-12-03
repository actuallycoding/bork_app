import 'package:bork_app/utils/date_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppDateUtils', () {
    test('dateOnly preserves the calendar date and removes time', () {
      final result = AppDateUtils.dateOnly(
        DateTime(2024, 6, 15, 23, 45),
      );

      expect(result, DateTime.utc(2024, 6, 15));
      expect(result.isUtc, isTrue);
    });

    test('calculateAge handles a month ending before the birth day', () {
      final age = AppDateUtils.calculateAge(
        DateTime(2023, 1, 31),
        asOf: DateTime(2023, 2, 28),
      );

      expect(age, (years: 0, months: 1, days: 0));
    });

    test('calculateAge rejects a future birth date', () {
      expect(
        () => AppDateUtils.calculateAge(
          DateTime(2024, 1, 2),
          asOf: DateTime(2024, 1, 1),
        ),
        throwsArgumentError,
      );
    });
  });
}
