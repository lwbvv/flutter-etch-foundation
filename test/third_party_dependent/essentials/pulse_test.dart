import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/pulse.dart';

void main() {
  group('Pulse', () {
    group('초기 상태', () {
      test('생성 직후 shouldConsume은 true다', () {
        final pulse = Pulse<int>(42);
        expect(pulse.shouldConsume, true);
      });

      test('생성 직후 == 연산자는 false를 반환한다', () {
        final pulse = Pulse<int>(1);
        final other = Pulse<int>(1);
        expect(pulse == other, false);
      });
    });

    group('value 접근 (소비)', () {
      test('value 접근 후 shouldConsume은 false가 된다', () {
        final pulse = Pulse<String>('hello');
        expect(pulse.shouldConsume, true);

        final _ = pulse.value;

        expect(pulse.shouldConsume, false);
      });

      test('value를 올바르게 반환한다', () {
        final pulse = Pulse<int>(99);
        expect(pulse.value, 99);
      });

      test('value 접근 후 == 연산자는 true를 반환한다', () {
        final pulse = Pulse<int>(1);
        final _ = pulse.value;

        expect(pulse == Object(), true);
      });
    });

    group('copyWith', () {
      test('새 값으로 copyWith하면 새 Pulse를 생성한다', () {
        final pulse = Pulse<int>(10);
        final copied = pulse.copyWith(value: 20);

        expect(copied.value, 20);
      });

      test('값 없이 copyWith하면 기존 값을 유지한다', () {
        final pulse = Pulse<int>(10);
        final copied = pulse.copyWith();

        expect(copied.value, 10);
      });

      test('copyWith으로 생성된 Pulse는 소비되지 않은 상태다', () {
        final original = Pulse<int>(5);
        final _ = original.value; // 원본 소비

        final copied = original.copyWith(value: 6);
        expect(copied.shouldConsume, true); // 복사본은 소비 안 됨
      });
    });

    group('copy 생성자', () {
      test('Pulse.copy는 같은 값을 가진 새 Pulse를 생성한다', () {
        final original = Pulse<String>('test');
        final copied = Pulse.copy(original);

        expect(copied.value, 'test');
      });

      test('Pulse.copy로 생성된 Pulse는 소비되지 않은 상태다', () {
        final original = Pulse<int>(1);
        final _ = original.value; // 원본 소비

        final copied = Pulse.copy(original);
        expect(copied.shouldConsume, true);
      });
    });

    group('hashCode', () {
      test('hashCode가 정의되어 있다', () {
        final pulse = Pulse<int>(42);
        expect(() => pulse.hashCode, returnsNormally);
      });
    });
  });
}
