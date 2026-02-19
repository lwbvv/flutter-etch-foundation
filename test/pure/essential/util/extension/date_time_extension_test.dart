import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/extension/date_time_extension.dart';

void main() {
  group('CalcDate (DateTimeExtension)', () {
    // 주의: isToday, isSameDate, isSameWeekday는 receiver(this)가 아닌
    // 파라미터 date를 기준으로 동작하는 구조

    group('isToday', () {
      test('오늘 날짜는 true를 반환한다', () {
        final dummy = DateTime(2000);
        final today = DateTime.now();
        expect(dummy.isToday(today), true);
      });

      test('어제 날짜는 false를 반환한다', () {
        final dummy = DateTime(2000);
        final yesterday = DateTime.now().subtract(const Duration(days: 1));
        expect(dummy.isToday(yesterday), false);
      });

      test('내일 날짜는 false를 반환한다', () {
        final dummy = DateTime(2000);
        final tomorrow = DateTime.now().add(const Duration(days: 1));
        expect(dummy.isToday(tomorrow), false);
      });

      test('시간이 달라도 같은 날이면 true를 반환한다', () {
        final dummy = DateTime(2000);
        final now = DateTime.now();
        final sameDay = DateTime(now.year, now.month, now.day, 0, 0, 1);
        expect(dummy.isToday(sameDay), true);
      });
    });

    group('isSameDate', () {
      test('같은 날짜는 true를 반환한다', () {
        final dummy = DateTime(2000);
        final d1 = DateTime(2024, 3, 15, 10, 30);
        final d2 = DateTime(2024, 3, 15, 22, 0);
        expect(dummy.isSameDate(d1, d2), true);
      });

      test('다른 날짜는 false를 반환한다', () {
        final dummy = DateTime(2000);
        final d1 = DateTime(2024, 3, 15);
        final d2 = DateTime(2024, 3, 16);
        expect(dummy.isSameDate(d1, d2), false);
      });

      test('다른 월은 false를 반환한다', () {
        final dummy = DateTime(2000);
        final d1 = DateTime(2024, 3, 15);
        final d2 = DateTime(2024, 4, 15);
        expect(dummy.isSameDate(d1, d2), false);
      });

      test('다른 연도는 false를 반환한다', () {
        final dummy = DateTime(2000);
        final d1 = DateTime(2023, 3, 15);
        final d2 = DateTime(2024, 3, 15);
        expect(dummy.isSameDate(d1, d2), false);
      });
    });

    group('isSameWeekday', () {
      test('같은 요일은 true를 반환한다', () {
        final dummy = DateTime(2000);
        // 2024-01-01은 월요일, 2024-01-08도 월요일
        final d1 = DateTime(2024, 1, 1);
        final d2 = DateTime(2024, 1, 8);
        expect(dummy.isSameWeekday(d1, d2), true);
      });

      test('다른 요일은 false를 반환한다', () {
        final dummy = DateTime(2000);
        final d1 = DateTime(2024, 1, 1); // 월요일
        final d2 = DateTime(2024, 1, 2); // 화요일
        expect(dummy.isSameWeekday(d1, d2), false);
      });
    });

    group('dayOfYear', () {
      test('1월 1일은 1이다', () {
        expect(DateTime(2024, 1, 1).dayOfYear, 1);
      });

      test('1월 31일은 31이다', () {
        expect(DateTime(2024, 1, 31).dayOfYear, 31);
      });

      test('2월 1일은 32이다 (비윤년)', () {
        expect(DateTime(2023, 2, 1).dayOfYear, 32);
      });

      test('3월 1일은 비윤년에서 60이다', () {
        expect(DateTime(2023, 3, 1).dayOfYear, 60);
      });

      test('3월 1일은 윤년에서 61이다', () {
        expect(DateTime(2024, 3, 1).dayOfYear, 61);
      });

      test('12월 31일은 비윤년에서 365이다', () {
        expect(DateTime(2023, 12, 31).dayOfYear, 365);
      });

      test('12월 31일은 윤년에서 366이다', () {
        expect(DateTime(2024, 12, 31).dayOfYear, 366);
      });
    });

    group('isLeapYear', () {
      test('400으로 나누어지는 해는 윤년이다', () {
        expect(DateTime(2000).isLeapYear, true);
        expect(DateTime(400).isLeapYear, true);
      });

      test('100으로 나누어지지만 400으로 나누어지지 않으면 평년이다', () {
        expect(DateTime(1900).isLeapYear, false);
        expect(DateTime(2100).isLeapYear, false);
      });

      test('4로 나누어지고 100으로 나누어지지 않으면 윤년이다', () {
        expect(DateTime(2024).isLeapYear, true);
        expect(DateTime(2020).isLeapYear, true);
      });

      test('4로 나누어지지 않으면 평년이다', () {
        expect(DateTime(2023).isLeapYear, false);
        expect(DateTime(2019).isLeapYear, false);
      });
    });

    group('isAfterWithoutTime', () {
      test('시간이 달라도 같은 날은 false를 반환한다', () {
        final a = DateTime(2024, 3, 15, 23, 59);
        final b = DateTime(2024, 3, 15, 0, 0);
        expect(a.isAfterWithoutTime(b), false);
      });

      test('다음 날보다 이전이면 false를 반환한다', () {
        final a = DateTime(2024, 3, 14);
        final b = DateTime(2024, 3, 15);
        expect(a.isAfterWithoutTime(b), false);
      });

      test('이전 날보다 이후이면 true를 반환한다', () {
        final a = DateTime(2024, 3, 16);
        final b = DateTime(2024, 3, 15);
        expect(a.isAfterWithoutTime(b), true);
      });
    });

    group('isBeforeWithoutTime', () {
      test('시간이 달라도 같은 날은 false를 반환한다', () {
        final a = DateTime(2024, 3, 15, 0, 0);
        final b = DateTime(2024, 3, 15, 23, 59);
        expect(a.isBeforeWithoutTime(b), false);
      });

      test('이전 날은 true를 반환한다', () {
        final a = DateTime(2024, 3, 14);
        final b = DateTime(2024, 3, 15);
        expect(a.isBeforeWithoutTime(b), true);
      });

      test('이후 날은 false를 반환한다', () {
        final a = DateTime(2024, 3, 16);
        final b = DateTime(2024, 3, 15);
        expect(a.isBeforeWithoutTime(b), false);
      });
    });
  });
}
