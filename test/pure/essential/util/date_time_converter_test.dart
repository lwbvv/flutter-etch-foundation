import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/date_time_converter.dart';

void main() {
  group('DateTimeConverter', () {
    group('parseUtcIsoDateTimeOrNull', () {
      test('유효한 ISO 8601 문자열을 파싱한다', () {
        final result = DateTimeConverter.parseUtcIsoDateTimeOrNull('2024-03-15T10:30:00Z');
        expect(result, isNotNull);
        expect(result!.isUtc, true);
        expect(result.year, 2024);
        expect(result.month, 3);
        expect(result.day, 15);
      });

      test('null 입력은 null을 반환한다', () {
        expect(DateTimeConverter.parseUtcIsoDateTimeOrNull(null), null);
      });

      test('잘못된 날짜 문자열은 debug 모드에서 AssertionError를 발생시킨다', () {
        // assert(false)가 포함된 catch 블록이 실행되므로 테스트 모드에서는 AssertionError 발생
        expect(
          () => DateTimeConverter.parseUtcIsoDateTimeOrNull('not-a-date'),
          throwsA(isA<AssertionError>()),
        );
      });

      test('UTC로 변환된다', () {
        final result = DateTimeConverter.parseUtcIsoDateTimeOrNull('2024-01-01T00:00:00+09:00');
        expect(result, isNotNull);
        expect(result!.isUtc, true);
      });
    });

    group('parseUtcIsoDateTimeOrSinceEpoch', () {
      test('유효한 문자열은 파싱된 DateTime을 반환한다', () {
        final result = DateTimeConverter.parseUtcIsoDateTimeOrSinceEpoch('2024-03-15T10:30:00Z');
        expect(result.year, 2024);
      });

      test('null 입력은 debug 모드에서 AssertionError를 발생시킨다', () {
        // assert(false)를 포함하므로 테스트(debug) 모드에서는 AssertionError 발생
        expect(
          () => DateTimeConverter.parseUtcIsoDateTimeOrSinceEpoch(null),
          throwsA(isA<AssertionError>()),
        );
      });
    });

    group('parseUtcIsoDateTimeOrNow', () {
      test('유효한 문자열은 파싱된 DateTime을 반환한다', () {
        final result = DateTimeConverter.parseUtcIsoDateTimeOrNow('2024-03-15T10:30:00Z');
        expect(result.year, 2024);
      });

      test('null 입력은 debug 모드에서 AssertionError를 발생시킨다', () {
        // assert(false)를 포함하므로 테스트(debug) 모드에서는 AssertionError 발생
        expect(
          () => DateTimeConverter.parseUtcIsoDateTimeOrNow(null),
          throwsA(isA<AssertionError>()),
        );
      });
    });

    group('dateTimeFromJson & dateTimeToMillisecondsSinceEpoch', () {
      test('timestamp에서 DateTime으로 변환한다', () {
        final timestamp = 1710489600000; // 2024-03-15T12:00:00Z 근처
        final dt = DateTimeConverter.dateTimeFromJson(timestamp);
        expect(dt.millisecondsSinceEpoch, timestamp);
      });

      test('DateTime에서 timestamp로 변환한다', () {
        final dt = DateTime(2024, 3, 15, 12, 0, 0);
        final timestamp = DateTimeConverter.dateTimeToMillisecondsSinceEpoch(dt);
        expect(timestamp, dt.millisecondsSinceEpoch);
      });

      test('왕복 변환이 일치한다', () {
        final original = DateTime(2024, 6, 1, 10, 30, 0);
        final timestamp = DateTimeConverter.dateTimeToMillisecondsSinceEpoch(original);
        final restored = DateTimeConverter.dateTimeFromJson(timestamp);
        expect(restored.millisecondsSinceEpoch, original.millisecondsSinceEpoch);
      });
    });

    group('dateTimeToIsoUtc', () {
      test('UTC ISO 8601 문자열로 변환한다', () {
        final dt = DateTime.utc(2024, 3, 15, 10, 30, 0);
        final iso = DateTimeConverter.dateTimeToIsoUtc(dt);
        expect(iso, '2024-03-15T10:30:00.000Z');
      });
    });

    group('timestampToDate & dateToTimestamp', () {
      test('초 단위 timestamp에서 날짜로 변환한다', () {
        // 2024-01-01 00:00:00 UTC in seconds
        final timestamp = DateTime.utc(2024, 1, 1).millisecondsSinceEpoch ~/ 1000;
        final dt = DateTimeConverter.timestampToDate(timestamp);
        expect(dt.year, 2024);
        expect(dt.month, 1);
        expect(dt.day, 1);
      });

      test('날짜에서 초 단위 timestamp로 변환한다', () {
        final dt = DateTime(2024, 1, 1);
        final timestamp = DateTimeConverter.dateToTimestamp(dt);
        expect(timestamp, isPositive);
      });
    });

    group('secondsToTime & timeToSeconds', () {
      test('0초는 00:00:00 이다', () {
        final time = DateTimeConverter.secondsToTime(0);
        expect(time.hour, 0);
        expect(time.minute, 0);
        expect(time.second, 0);
      });

      test('3661초는 01:01:01 이다', () {
        final time = DateTimeConverter.secondsToTime(3661);
        expect(time.hour, 1);
        expect(time.minute, 1);
        expect(time.second, 1);
      });

      test('시간에서 초로 변환한다', () {
        final time = DateTime.utc(1970, 1, 1, 1, 30, 0);
        expect(DateTimeConverter.timeToSeconds(time), 5400); // 1*3600 + 30*60
      });

      test('secondsToTime ↔ timeToSeconds 왕복', () {
        const seconds = 7384;
        final time = DateTimeConverter.secondsToTime(seconds);
        final restored = DateTimeConverter.timeToSeconds(time);
        expect(restored, seconds);
      });
    });
  });
}
