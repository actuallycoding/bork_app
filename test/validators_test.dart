import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators.pupBirthday', () {
    test('requires a birthday', () {
      expect(Validators.pupBirthday(null), pupBirthdayRequired);
    });

    test('rejects a future birthday', () {
      expect(
        Validators.pupBirthday(DateTime.now().add(const Duration(days: 1))),
        pupBirthdayFutureError,
      );
    });

    test('accepts a birthday in the past', () {
      expect(
        Validators.pupBirthday(
            DateTime.now().subtract(const Duration(days: 1))),
        isNull,
      );
    });
  });

  group('Validators.pupSex', () {
    test('accepts male and female values', () {
      expect(Validators.pupSex('male'), isNull);
      expect(Validators.pupSex('female'), isNull);
    });

    test('requires a valid sex choice', () {
      expect(Validators.pupSex(null), selectionRequired);
      expect(Validators.pupSex('unknown'), selectionRequired);
    });
  });

  group('Validators.pupSterilisation', () {
    test('accepts both yes and no answers', () {
      expect(Validators.pupSterilisation(true), isNull);
      expect(Validators.pupSterilisation(false), isNull);
    });

    test('requires an answer', () {
      expect(
        Validators.pupSterilisation(null),
        selectionRequired,
      );
    });
  });
}
