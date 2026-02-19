import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/throttle.dart';

void main() {
  group('Throttle', () {
    test('첫 번째 호출은 즉시 실행된다', () {
      final throttle = Throttle(const Duration(milliseconds: 100));
      bool called = false;

      throttle.call(() => called = true);

      expect(called, true);
    });

    test('쿨다운 중 두 번째 호출은 무시된다', () {
      final throttle = Throttle(const Duration(milliseconds: 200));
      int count = 0;

      throttle.call(() => count++);
      throttle.call(() => count++);
      throttle.call(() => count++);

      expect(count, 1);

      throttle.dispose();
    });

    test('쿨다운 후에는 다시 실행된다', () async {
      final throttle = Throttle(const Duration(milliseconds: 50));
      int count = 0;

      throttle.call(() => count++); // 1번 실행
      await Future.delayed(const Duration(milliseconds: 100));
      throttle.call(() => count++); // 2번 실행

      expect(count, 2);

      throttle.dispose();
    });

    test('쿨다운 중에는 실행되지 않는다', () async {
      final throttle = Throttle(const Duration(milliseconds: 200));
      int count = 0;

      throttle.call(() => count++);

      await Future.delayed(const Duration(milliseconds: 50));
      throttle.call(() => count++); // 쿨다운 중 → 무시

      expect(count, 1);

      throttle.dispose();
    });

    test('dispose 후 추가 dispose가 안전하다', () {
      final throttle = Throttle(const Duration(milliseconds: 100));
      throttle.dispose();
      expect(() => throttle.dispose(), returnsNormally);
    });
  });
}
