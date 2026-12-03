class AppDateUtils {
  const AppDateUtils._();

  /// Removes the time component for calendar-date calculations.
  static DateTime dateOnly(DateTime date) {
    return DateTime.utc(
      date.year,
      date.month,
      date.day,
    );
  }

  /// Calculates age using calendar years, months and days.
  static ({int years, int months, int days}) calculateAge(
    DateTime birthDate, {
    DateTime? asOf,
  }) {
    final birth = dateOnly(birthDate);
    final today = dateOnly(asOf ?? DateTime.now());

    if (birth.isAfter(today)) {
      throw ArgumentError(
        'Birth date cannot be in the future.',
      );
    }

    var totalMonths =
        (today.year - birth.year) * 12 + today.month - birth.month;

    var anniversary = _addMonths(birth, totalMonths);

    if (anniversary.isAfter(today)) {
      totalMonths--;
      anniversary = _addMonths(birth, totalMonths);
    }

    return (
      years: totalMonths ~/ 12,
      months: totalMonths % 12,
      days: today.difference(anniversary).inDays,
    );
  }

  /// Checks whether a calendar date is in the future.
  static bool isFutureDate(DateTime date) {
    return dateOnly(date).isAfter(
      dateOnly(DateTime.now()),
    );
  }

  /// Adds calendar months while handling shorter months.
  static DateTime _addMonths(
    DateTime date,
    int months,
  ) {
    final target = DateTime.utc(
      date.year,
      date.month + months,
    );

    final lastDay = DateTime.utc(
      target.year,
      target.month + 1,
      0,
    ).day;

    final day = date.day > lastDay ? lastDay : date.day;

    return DateTime.utc(
      target.year,
      target.month,
      day,
    );
  }
}
