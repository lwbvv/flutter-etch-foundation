extension CalcDate on DateTime {
  // 날짜만 비교
  bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  // 똑같은 날인지 비교
  bool isSameDate(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  bool isTodaySameWeekday(DateTime date) {
    DateTime today = DateTime.now();
    return date.weekday == today.weekday;
  }

  bool isSameWeekday(DateTime date1, DateTime date2) {
    return date1.weekday == date2.weekday;
  }

  int get dayOfYear {
    final fixedDaysInMonths = [
      0, // placeholder for 0-index
      31, // Jan
      isLeapYear ? 29 : 28, // Feb (윤년 반영)
      31, // Mar
      30, // Apr
      31, // May
      30, // Jun
      31, // Jul
      31, // Aug
      30, // Sep
      31, // Oct
      30, // Nov
      31, // Dec
    ];

    int dayCount = 0;
    for (int m = 1; m < month; m++) {
      dayCount += fixedDaysInMonths[m];
    }
    dayCount += day;
    return dayCount;
  }

  bool get isLeapYear {
    if (year % 4 != 0) return false;
    if (year % 100 != 0) return true;
    return year % 400 == 0;
  }

  bool isAfterWithoutTime(DateTime other) {
    final it = DateTime(year, month, day);
    final newOther = DateTime(other.year, other.month, other.day);

    return it.isAfter(newOther);
  }

  bool isBeforeWithoutTime(DateTime other) {
    final it = DateTime(year, month, day);
    final newOther = DateTime(other.year, other.month, other.day);

    return it.isBefore(newOther);
  }
}
