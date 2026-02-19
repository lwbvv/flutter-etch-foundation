import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/weekday.dart';

void main() {
  group('Weekday', () {
    test('toString이 한국어 요일을 반환한다', () {
      expect(Weekday.monday.toString(), '월');
      expect(Weekday.tuesday.toString(), '화');
      expect(Weekday.wednesday.toString(), '수');
      expect(Weekday.thursday.toString(), '목');
      expect(Weekday.friday.toString(), '금');
      expect(Weekday.saturday.toString(), '토');
      expect(Weekday.sunday.toString(), '일');
    });

    test('모든 요일 값이 존재한다', () {
      expect(Weekday.values.length, 7);
    });
  });

  group('Days', () {
    group('fromList', () {
      test('빈 리스트는 -1을 반환한다', () {
        expect(Days.fromList([]), -1);
      });

      test('단일 요일 비트마스크', () {
        expect(Days.fromList([Weekday.monday]), Days.monday);
        expect(Days.fromList([Weekday.tuesday]), Days.tuesday);
        expect(Days.fromList([Weekday.wednesday]), Days.wednesday);
        expect(Days.fromList([Weekday.thursday]), Days.thursday);
        expect(Days.fromList([Weekday.friday]), Days.friday);
        expect(Days.fromList([Weekday.saturday]), Days.saturday);
        expect(Days.fromList([Weekday.sunday]), Days.sunday);
      });

      test('여러 요일의 비트마스크', () {
        final bitmask = Days.fromList([Weekday.monday, Weekday.friday]);
        expect(bitmask & Days.monday, isNonZero);
        expect(bitmask & Days.friday, isNonZero);
        expect(bitmask & Days.tuesday, 0);
      });

      test('평일(월~금) 비트마스크', () {
        final bitmask = Days.fromList([
          Weekday.monday,
          Weekday.tuesday,
          Weekday.wednesday,
          Weekday.thursday,
          Weekday.friday,
        ]);
        expect(bitmask & Days.saturday, 0);
        expect(bitmask & Days.sunday, 0);
      });
    });

    group('toList', () {
      test('-1은 빈 리스트를 반환한다', () {
        expect(Days.toList(-1), []);
      });

      test('0은 빈 리스트를 반환한다', () {
        expect(Days.toList(0), []);
      });

      test('단일 요일 비트마스크 → 리스트', () {
        expect(Days.toList(Days.monday), [Weekday.monday]);
        expect(Days.toList(Days.saturday), [Weekday.saturday]);
      });

      test('여러 요일 비트마스크 → 리스트', () {
        final bitmask = Days.monday | Days.wednesday | Days.friday;
        final days = Days.toList(bitmask);
        expect(days, containsAll([Weekday.monday, Weekday.wednesday, Weekday.friday]));
        expect(days.length, 3);
      });

      test('fromList ↔ toList 왕복 변환', () {
        final original = [Weekday.monday, Weekday.tuesday, Weekday.sunday];
        final bitmask = Days.fromList(original);
        final restored = Days.toList(bitmask);
        expect(restored, containsAll(original));
        expect(restored.length, original.length);
      });
    });

    group('비트 상수', () {
      test('none은 0이다', () {
        expect(Days.none, 0);
      });

      test('각 요일 비트는 서로 겹치지 않는다', () {
        final allBits = [
          Days.monday,
          Days.tuesday,
          Days.wednesday,
          Days.thursday,
          Days.friday,
          Days.saturday,
          Days.sunday,
        ];

        for (int i = 0; i < allBits.length; i++) {
          for (int j = 0; j < allBits.length; j++) {
            if (i != j) {
              expect(allBits[i] & allBits[j], 0);
            }
          }
        }
      });
    });
  });
}
