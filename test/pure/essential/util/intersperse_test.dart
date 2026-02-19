import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/intersperse.dart';

void main() {
  group('intersperse', () {
    test('빈 리스트는 빈 결과를 반환한다', () {
      expect(intersperse(0, <int>[]).toList(), []);
    });

    test('단일 요소 리스트는 그대로 반환한다', () {
      expect(intersperse(0, [1]).toList(), [1]);
    });

    test('두 요소 사이에 구분자를 삽입한다', () {
      expect(intersperse(0, [1, 2]).toList(), [1, 0, 2]);
    });

    test('여러 요소 사이에 구분자를 삽입한다', () {
      expect(intersperse(0, [1, 2, 3]).toList(), [1, 0, 2, 0, 3]);
    });

    test('문자열에도 동작한다', () {
      expect(intersperse('-', ['a', 'b', 'c']).toList(), ['a', '-', 'b', '-', 'c']);
    });
  });

  group('intersperseOuter', () {
    test('빈 리스트는 빈 결과를 반환한다', () {
      expect(intersperseOuter(0, <int>[]).toList(), []);
    });

    test('단일 요소 리스트에 앞뒤로 구분자를 삽입한다', () {
      expect(intersperseOuter(0, [1]).toList(), [0, 1, 0]);
    });

    test('두 요소 리스트에 구분자를 삽입한다', () {
      // intersperseOuter는 요소 사이에도, 양끝에도 구분자를 삽입
      expect(intersperseOuter(0, [1, 2]).toList(), [0, 1, 0, 2, 0]);
    });
  });

  group('padEnds', () {
    test('빈 리스트는 빈 결과를 반환한다', () {
      expect(padEnds(0, <int>[]).toList(), []);
    });

    test('단일 요소에 앞뒤로 패딩을 추가한다', () {
      expect(padEnds(0, [1]).toList(), [0, 1, 0]);
    });

    test('여러 요소에 앞뒤로만 패딩을 추가한다', () {
      expect(padEnds(0, [1, 2]).toList(), [0, 1, 2, 0]);
    });
  });

  group('prepend', () {
    test('빈 리스트는 빈 결과를 반환한다', () {
      expect(prepend(0, <int>[]).toList(), []);
    });

    test('단일 요소 앞에 추가한다', () {
      expect(prepend(0, [1]).toList(), [0, 1]);
    });

    test('여러 요소 앞에 하나만 추가한다', () {
      expect(prepend(0, [1, 2]).toList(), [0, 1, 2]);
    });
  });

  group('append', () {
    test('빈 리스트는 빈 결과를 반환한다', () {
      expect(append(0, <int>[]).toList(), []);
    });

    test('단일 요소 뒤에 추가한다', () {
      expect(append(0, [1]).toList(), [1, 0]);
    });

    test('여러 요소 뒤에 하나만 추가한다', () {
      expect(append(0, [1, 2]).toList(), [1, 2, 0]);
    });
  });
}
