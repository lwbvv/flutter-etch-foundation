import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/either.dart';

void main() {
  group('Either', () {
    group('Either.left', () {
      test('Left 인스턴스를 생성한다', () {
        final either = Either<String, int>.left('left value');
        expect(either, isA<Left<String, int>>());
      });

      test('Left에서 값을 꺼낼 수 있다', () {
        final either = Either<String, int>.left('hello');
        final left = either as Left<String, int>;
        expect(left.value, 'hello');
      });
    });

    group('Either.right', () {
      test('Right 인스턴스를 생성한다', () {
        final either = Either<String, int>.right(42);
        expect(either, isA<Right<String, int>>());
      });

      test('Right에서 값을 꺼낼 수 있다', () {
        final either = Either<String, int>.right(100);
        final right = either as Right<String, int>;
        expect(right.value, 100);
      });
    });

    group('when()', () {
      test('Left일 때 left 콜백이 호출된다', () {
        final either = Either<String, int>.left('from left');
        final result = either.when(
          (l) => 'left: $l',
          (r) => 'right: $r',
        );
        expect(result, 'left: from left');
      });

      test('Right일 때 right 콜백이 호출된다', () {
        final either = Either<String, int>.right(7);
        final result = either.when(
          (l) => 'left: $l',
          (r) => 'right: $r',
        );
        expect(result, 'right: 7');
      });

      test('Left일 때 right 콜백이 호출되지 않는다', () {
        final either = Either<String, int>.left('l');
        bool rightCalled = false;
        either.when(
          (_) => null,
          (_) => rightCalled = true,
        );
        expect(rightCalled, false);
      });

      test('Right일 때 left 콜백이 호출되지 않는다', () {
        final either = Either<String, int>.right(1);
        bool leftCalled = false;
        either.when(
          (_) => leftCalled = true,
          (_) => null,
        );
        expect(leftCalled, false);
      });
    });

    group('패턴 매칭', () {
      test('Left switch 패턴 매칭이 동작한다', () {
        final Either<String, int> either = Either.left('err');
        final value = switch (either) {
          Left(value: final v) => v,
          Right() => 'right',
        };
        expect(value, 'err');
      });

      test('Right switch 패턴 매칭이 동작한다', () {
        final Either<String, int> either = Either.right(42);
        final value = switch (either) {
          Left() => -1,
          Right(value: final v) => v,
        };
        expect(value, 42);
      });
    });
  });
}
