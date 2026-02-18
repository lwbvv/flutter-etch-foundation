abstract class DateTimeConverter {
  /// 날짜가 잘 못 보이는게 크리티컬하지 않은 부분에서 사용
  /// 결제같이 크리티컬한 부분은 사용하지 말 것
  static DateTime parseUtcIsoDateTimeOrSinceEpoch(String? input) {
    final DateTime? dateTime = parseUtcIsoDateTimeOrNull(input);

    if (dateTime == null) {
      assert(false, 'dateTime is Null!!!!!');
      return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
    }

    return dateTime;
  }

  /// 날짜가 잘 못 보이는게 크리티컬하지 않은 부분에서 사용
  /// 결제같이 크리티컬한 부분은 사용하지 말 것
  static DateTime parseUtcIsoDateTimeOrNow(String? input) {
    final DateTime? dateTime = parseUtcIsoDateTimeOrNull(input);

    if (dateTime == null) {
      assert(false, 'dateTime is Null!!!!!');
      return DateTime.now();
    }

    return dateTime;
  }

  static DateTime? parseUtcIsoDateTimeOrNull(String? input) {
    if (input == null) {
      return null;
    }

    try {
      return DateTime.parse(input).toUtc();
    } catch (e) {
      assert(false, e.toString());
      return null;
    }
  }

  static DateTime dateTimeFromJson(int timestamp) =>
      DateTime.fromMillisecondsSinceEpoch(timestamp);

  static int dateTimeToMillisecondsSinceEpoch(DateTime dateTime) =>
      dateTime.millisecondsSinceEpoch;

  static String dateTimeToIsoUtc(DateTime dateTime) => dateTime.toUtc().toIso8601String();


  /// ✅ 타임스탬프 변환 (연-월-일)
  static DateTime timestampToDate(int timestamp) =>
      DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: true);

  static int dateToTimestamp(DateTime date) =>
      DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/
          1000;

  /// ✅ 초 → 시간 변환 (시:분:초)
  static DateTime secondsToTime(int seconds) {
    return DateTime.utc(1970, 1, 1, seconds ~/ 3600, (seconds % 3600) ~/ 60, seconds % 60);
  }

  static int timeToSeconds(DateTime time) =>
      time.hour * 3600 + time.minute * 60 + time.second;
}