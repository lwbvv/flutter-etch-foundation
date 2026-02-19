import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/extension/iterable_extension.dart';

void main() {
  group('IntersperseExtensions', () {
    group('intersperse', () {
      test('빈 iterable은 빈 결과를 반환한다', () {
        expect(<int>[].intersperse(0).toList(), []);
      });

      test('단일 요소는 그대로 반환한다', () {
        expect([1].intersperse(0).toList(), [1]);
      });

      test('두 요소 사이에 구분자가 삽입된다', () {
        expect([1, 2].intersperse(0).toList(), [1, 0, 2]);
      });

      test('세 요소 사이에 구분자가 삽입된다', () {
        expect([1, 2, 3].intersperse(0).toList(), [1, 0, 2, 0, 3]);
      });

      test('문자열 iterable에도 동작한다', () {
        expect(['a', 'b', 'c'].intersperse('-').toList(), ['a', '-', 'b', '-', 'c']);
      });
    });

    group('intersperseOuter', () {
      test('빈 iterable은 빈 결과를 반환한다', () {
        expect(<int>[].intersperseOuter(0).toList(), []);
      });

      test('단일 요소에 앞뒤로 구분자가 붙는다', () {
        expect([1].intersperseOuter(0).toList(), [0, 1, 0]);
      });

      test('두 요소에 앞뒤 + 사이에도 구분자가 붙는다', () {
        // intersperseOuter는 요소 사이에도, 양끝에도 구분자를 삽입
        expect([1, 2].intersperseOuter(0).toList(), [0, 1, 0, 2, 0]);
      });
    });

    group('padEnds', () {
      test('빈 iterable은 빈 결과를 반환한다', () {
        expect(<int>[].padEnds(0).toList(), []);
      });

      test('단일 요소에 앞뒤 패딩이 추가된다', () {
        expect([1].padEnds(0).toList(), [0, 1, 0]);
      });

      test('두 요소에 앞뒤만 패딩이 추가된다', () {
        expect([1, 2].padEnds(0).toList(), [0, 1, 2, 0]);
      });
    });

    group('prepend', () {
      test('빈 iterable은 빈 결과를 반환한다', () {
        expect(<int>[].prepend(0).toList(), []);
      });

      test('단일 요소 앞에 추가된다', () {
        expect([1].prepend(0).toList(), [0, 1]);
      });

      test('여러 요소 맨 앞에 하나만 추가된다', () {
        expect([1, 2, 3].prepend(0).toList(), [0, 1, 2, 3]);
      });
    });

    group('append', () {
      test('빈 iterable은 빈 결과를 반환한다', () {
        expect(<int>[].append(0).toList(), []);
      });

      test('단일 요소 뒤에 추가된다', () {
        expect([1].append(0).toList(), [1, 0]);
      });

      test('여러 요소 맨 뒤에 하나만 추가된다', () {
        expect([1, 2, 3].append(0).toList(), [1, 2, 3, 0]);
      });
    });
  });
}
