import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/sentinel.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/result.dart';

void main() {
  group('Sentinel', () {
    test('인스턴스를 생성할 수 있다', () {
      expect(() => Sentinel(), returnsNormally);
    });

    test('Object를 상속한다', () {
      final sentinel = Sentinel();
      expect(sentinel, isA<Object>());
    });

    test('Result<Sentinel, E>와 함께 사용할 수 있다', () {
      final result = Result<Sentinel, String>.ok(Sentinel());
      expect(result, isA<Ok<Sentinel, String>>());
    });

    test('Result.ok(Sentinel())에서 when으로 성공 여부를 확인한다', () {
      final result = Result<Sentinel, String>.ok(Sentinel());
      bool isSuccess = false;

      result.when(
        (_) => isSuccess = true,
        (_) => null,
      );

      expect(isSuccess, true);
    });

    test('값 없이 성공만 표현하는 Result.failure와 비교한다', () {
      final success = Result<Sentinel, String>.ok(Sentinel());
      final failure = Result<Sentinel, String>.failure('error');

      final successOutput = success.when((_) => 'ok', (_) => 'fail');
      final failureOutput = failure.when((_) => 'ok', (_) => 'fail');

      expect(successOutput, 'ok');
      expect(failureOutput, 'fail');
    });
  });
}
