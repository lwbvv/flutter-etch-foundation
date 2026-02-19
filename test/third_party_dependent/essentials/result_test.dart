import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/result.dart';

void main() {
  group('Result', () {
    group('Result.ok', () {
      test('Ok 인스턴스를 생성한다', () {
        final result = Result<int, String>.ok(42);
        expect(result, isA<Ok<int, String>>());
      });

      test('Ok에서 값을 꺼낼 수 있다', () {
        final result = Result<int, String>.ok(42);
        final ok = result as Ok<int, String>;
        expect(ok.value, 42);
      });

      test('문자열 값도 Ok로 감쌀 수 있다', () {
        final result = Result<String, int>.ok('hello');
        final ok = result as Ok<String, int>;
        expect(ok.value, 'hello');
      });
    });

    group('Result.failure', () {
      test('Failure 인스턴스를 생성한다', () {
        final result = Result<int, String>.failure('error');
        expect(result, isA<Failure<int, String>>());
      });

      test('Failure에서 에러를 꺼낼 수 있다', () {
        final result = Result<int, String>.failure('something went wrong');
        final failure = result as Failure<int, String>;
        expect(failure.error, 'something went wrong');
      });
    });

    group('when()', () {
      test('Ok일 때 ok 콜백이 호출된다', () {
        final result = Result<int, String>.ok(10);
        final output = result.when(
          (value) => 'success: $value',
          (error) => 'failure: $error',
        );
        expect(output, 'success: 10');
      });

      test('Failure일 때 failure 콜백이 호출된다', () {
        final result = Result<int, String>.failure('err');
        final output = result.when(
          (value) => 'success: $value',
          (error) => 'failure: $error',
        );
        expect(output, 'failure: err');
      });

      test('Ok일 때 failure 콜백이 호출되지 않는다', () {
        final result = Result<int, String>.ok(1);
        bool failureCalled = false;
        result.when(
          (_) => null,
          (_) => failureCalled = true,
        );
        expect(failureCalled, false);
      });

      test('Failure일 때 ok 콜백이 호출되지 않는다', () {
        final result = Result<int, String>.failure('err');
        bool okCalled = false;
        result.when(
          (_) => okCalled = true,
          (_) => null,
        );
        expect(okCalled, false);
      });

      test('when()의 반환값이 올바르게 전달된다', () {
        final ok = Result<int, String>.ok(5);
        final failure = Result<int, String>.failure('error');

        expect(ok.when((v) => v * 2, (_) => -1), 10);
        expect(failure.when((v) => v * 2, (_) => -1), -1);
      });
    });

    group('패턴 매칭', () {
      test('switch 패턴 매칭이 동작한다', () {
        final Result<int, String> result = Result.ok(99);

        final value = switch (result) {
          Ok(value: final v) => v,
          Failure() => -1,
        };

        expect(value, 99);
      });

      test('Failure 패턴 매칭이 동작한다', () {
        final Result<int, String> result = Result.failure('fail');

        final value = switch (result) {
          Ok() => 0,
          Failure(error: final e) => e,
        };

        expect(value, 'fail');
      });
    });
  });
}
