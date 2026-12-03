import 'package:bork_app/theme/app_content.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatAge', () {
    test('formats years and months', () {
      expect(
        formatAge(years: 1, months: 2, days: 10),
        '1 year 2 months old',
      );
    });

    test('formats weeks and days when under one month', () {
      expect(formatAge(years: 0, months: 0, days: 14), '2 weeks old');
      expect(formatAge(years: 0, months: 0, days: 1), '1 day old');
    });

    test('formats zero age as Born today', () {
      expect(formatAge(years: 0, months: 0, days: 0), 'Born today');
    });
  });
}
