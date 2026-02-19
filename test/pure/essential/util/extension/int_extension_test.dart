import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/extension/int_extension.dart';

void main() {
  group('IntExtension', () {
    group('toFormatSecondsToHms', () {
      test('0초는 00:00:00을 반환한다', () {
        expect(0.toFormatSecondsToHms, '00:00:00');
      });

      test('59초는 00:00:59를 반환한다', () {
        expect(59.toFormatSecondsToHms, '00:00:59');
      });

      test('60초는 00:01:00을 반환한다', () {
        expect(60.toFormatSecondsToHms, '00:01:00');
      });

      test('3600초(1시간)는 01:00:00을 반환한다', () {
        expect(3600.toFormatSecondsToHms, '01:00:00');
      });

      test('3661초는 01:01:01을 반환한다', () {
        expect(3661.toFormatSecondsToHms, '01:01:01');
      });

      test('36000초(10시간)는 10:00:00을 반환한다', () {
        expect(36000.toFormatSecondsToHms, '10:00:00');
      });

      test('90초는 00:01:30을 반환한다', () {
        expect(90.toFormatSecondsToHms, '00:01:30');
      });
    });

    group('toFormatSecondsToMs', () {
      test('0초는 00:00을 반환한다', () {
        expect(0.toFormatSecondsToMs, '00:00');
      });

      test('59초는 00:59를 반환한다', () {
        expect(59.toFormatSecondsToMs, '00:59');
      });

      test('60초는 01:00을 반환한다', () {
        expect(60.toFormatSecondsToMs, '01:00');
      });

      test('90초는 01:30을 반환한다', () {
        expect(90.toFormatSecondsToMs, '01:30');
      });

      test('3600초는 00:00을 반환한다 (시간은 버림)', () {
        // 3600초 → 60분 % 60 = 0분, 0초
        expect(3600.toFormatSecondsToMs, '00:00');
      });

      test('3661초는 01:01을 반환한다 (시간 제외)', () {
        expect(3661.toFormatSecondsToMs, '01:01');
      });

      test('두 자리로 패딩된다', () {
        expect(5.toFormatSecondsToMs, '00:05');
      });
    });
  });
}
