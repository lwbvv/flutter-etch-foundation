import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/debounce.dart';

void main() {
  group('Debounce', () {
    test('딜레이 후 액션이 실행된다', () async {
      final debounce = Debounce(delay: const Duration(milliseconds: 50));
      bool called = false;

      debounce.call(() => called = true);

      expect(called, false);
      await Future.delayed(const Duration(milliseconds: 100));
      expect(called, true);
    });

    test('딜레이 전에는 액션이 실행되지 않는다', () async {
      final debounce = Debounce(delay: const Duration(milliseconds: 200));
      bool called = false;

      debounce.call(() => called = true);

      await Future.delayed(const Duration(milliseconds: 50));
      expect(called, false);
    });

    test('여러 번 호출하면 마지막 호출만 실행된다', () async {
      final debounce = Debounce(delay: const Duration(milliseconds: 50));
      final calls = <int>[];

      debounce.call(() => calls.add(1));
      debounce.call(() => calls.add(2));
      debounce.call(() => calls.add(3));

      await Future.delayed(const Duration(milliseconds: 100));
      expect(calls, [3]);
    });

    test('첫 호출 후 딜레이 내에 재호출하면 타이머가 리셋된다', () async {
      final debounce = Debounce(delay: const Duration(milliseconds: 100));
      int callCount = 0;

      debounce.call(() => callCount++);
      await Future.delayed(const Duration(milliseconds: 60));

      // 아직 실행 안 됨, 여기서 재호출
      debounce.call(() => callCount++);
      await Future.delayed(const Duration(milliseconds: 60));

      // 재호출 후 딜레이 전이라 아직 실행 안 됨
      expect(callCount, 0);

      await Future.delayed(const Duration(milliseconds: 80));
      expect(callCount, 1);
    });

    test('dispose 후에는 액션이 실행되지 않는다', () async {
      final debounce = Debounce(delay: const Duration(milliseconds: 50));
      bool called = false;

      debounce.call(() => called = true);
      debounce.dispose();

      await Future.delayed(const Duration(milliseconds: 100));
      expect(called, false);
    });

    test('dispose 후 추가 dispose 호출도 안전하다', () {
      final debounce = Debounce(delay: const Duration(milliseconds: 50));
      debounce.dispose();
      expect(() => debounce.dispose(), returnsNormally);
    });
  });
}
