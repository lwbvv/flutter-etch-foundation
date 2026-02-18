enum Weekday {
  monday,
  tuesday,
  wednesday,
  thursday,
  friday,
  saturday,
  sunday;

  @override
  String toString() {
    // 나중에 localized Text 적용;
    switch (this) {
      case Weekday.monday:
        return '월';
      case Weekday.tuesday:
        return '화';
      case Weekday.wednesday:
        return '수';
      case Weekday.thursday:
        return '목';
      case Weekday.friday:
        return '금';
      case Weekday.saturday:
        return '토';
      case Weekday.sunday:
        return '일';
    }
  }
}

/// 데이터베이스에 직접 밀어 넣을 때 사용할 용도(거의 사용할 일 없음)
/// 🔹 반복 요일 비트마스크 변환 로직
class Days {
  static const int none = 0; // 0000001
  static const int monday = 1 << 0; // 0000001
  static const int tuesday = 1 << 1; // 0000010
  static const int wednesday = 1 << 2; // 0000100
  static const int thursday = 1 << 3; // 0001000
  static const int friday = 1 << 4; // 0010000
  static const int saturday = 1 << 5; // 0100000
  static const int sunday = 1 << 6; // 1000000

  static int fromList(List<Weekday> days) {
    if (days.isEmpty) {
      return -1;
    }

    int bitmask = 0;
    if (days.contains(Weekday.monday)) bitmask |= monday;
    if (days.contains(Weekday.tuesday)) bitmask |= tuesday;
    if (days.contains(Weekday.wednesday)) bitmask |= wednesday;
    if (days.contains(Weekday.thursday)) bitmask |= thursday;
    if (days.contains(Weekday.friday)) bitmask |= friday;
    if (days.contains(Weekday.saturday)) bitmask |= saturday;
    if (days.contains(Weekday.sunday)) bitmask |= sunday;
    return bitmask;
  }

  static List<Weekday> toList(int bitmask) {
    // 0000001
    // 0000010
    // 0000100
    // 0001000
    // 0010000
    // 0100000
    // 1000000
    if (bitmask == -1) {
      return [];
    }
    List<Weekday> days = [];
    if (bitmask & monday != 0) days.add(Weekday.monday);
    if (bitmask & tuesday != 0) days.add(Weekday.tuesday);
    if (bitmask & wednesday != 0) days.add(Weekday.wednesday);
    if (bitmask & thursday != 0) days.add(Weekday.thursday);
    if (bitmask & friday != 0) days.add(Weekday.friday);
    if (bitmask & saturday != 0) days.add(Weekday.saturday);
    if (bitmask & sunday != 0) days.add(Weekday.sunday);
    return days;
  }
}