import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/utils/date_utils.dart';

class Validators {
  const Validators._();

  static String? requiredText(
    String? value, {
    required String fieldName,
    int? maxLength,
  }) {
    final text = value?.trim() ?? '';

    if (text.isEmpty) {
      return 'Enter $fieldName.';
    }

    if (maxLength != null && text.length > maxLength) {
      return 'Use no more than $maxLength characters for $fieldName.';
    }

    return null;
  }

  static String? dogName(String? value) {
    return requiredText(
      value,
      fieldName: 'your pup’s name',
      maxLength: 50,
    );
  }

  static String? pupBirthday(DateTime? value) {
    if (value == null) {
      return pupBirthdayRequired;
    }

    if (AppDateUtils.isFutureDate(value)) {
      return pupBirthdayFutureError;
    }

    return null;
  }

  static String? pupSex(String? value) {
    if (value != 'male' && value != 'female') {
      return selectionRequired;
    }

    return null;
  }

  static String? pupSterilisation(bool? value) {
    return value == null ? selectionRequired : null;
  }

  static String? ownerName(String? value) {
    return requiredText(
      value,
      fieldName: 'your name',
      maxLength: 50,
    );
  }

  static String? email(String? value) {
    final requiredError = requiredText(
      value,
      fieldName: 'your email address',
    );
    if (requiredError != null) return requiredError;

    final normalized = value!.trim();

    final emailPattern = RegExp(
      r'^[^@\s]+@[^@\s.]+(?:\.[^@\s.]+)+$',
    );

    if (!emailPattern.hasMatch(normalized)) {
      return 'Enter a valid email address.';
    }

    return null;
  }

  static String? password(String? value, {int minimumLength = 8}) {
    if (value == null || value.isEmpty) return 'Enter a password.';
    if (value.length < minimumLength) {
      return 'Use at least $minimumLength characters.';
    }
    return null;
  }

  static String? positiveNumber(String? value, {required String fieldName}) {
    final requiredError = requiredText(value, fieldName: fieldName);
    if (requiredError != null) return requiredError;

    final number = double.tryParse(value!.trim());
    if (number == null || !number.isFinite || number <= 0) {
      return 'Enter a number greater than zero.';
    }
    return null;
  }
}
