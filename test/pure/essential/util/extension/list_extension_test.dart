import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/extension/list_extension.dart';

void main() {
  group('SafeIndexAccess.safeIndex', () {
    final list = [10, 20, 30, 40, 50];

    group('유효한 인덱스', () {
      test('첫 번째 요소를 반환한다', () {
        expect(list.safeIndex(0), 10);
      });

      test('마지막 요소를 반환한다', () {
        expect(list.safeIndex(4), 50);
      });

      test('중간 요소를 반환한다', () {
        expect(list.safeIndex(2), 30);
      });
    });

    group('범위 초과 인덱스', () {
      test('length와 같은 인덱스는 null을 반환한다', () {
        expect(list.safeIndex(5), null);
      });

      test('length보다 큰 인덱스는 null을 반환한다', () {
        expect(list.safeIndex(100), null);
      });

      test('음수 인덱스는 null을 반환한다', () {
        expect(list.safeIndex(-1), null);
      });
    });

    group('빈 리스트', () {
      test('빈 리스트에서 0 인덱스는 null을 반환한다', () {
        expect(<int>[].safeIndex(0), null);
      });

      test('빈 리스트에서 음수 인덱스는 null을 반환한다', () {
        expect(<int>[].safeIndex(-1), null);
      });
    });

    group('null 허용 타입', () {
      test('nullable 타입 리스트에서도 동작한다', () {
        final nullableList = <int?>[1, null, 3];
        expect(nullableList.safeIndex(1), null);
        expect(nullableList.safeIndex(0), 1);
      });
    });
  });
}
