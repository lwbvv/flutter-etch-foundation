import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/extension/future_wait_extension.dart';

void main() {
  group('TupleWaitFuture', () {
    group('wait2', () {
      test('두 Future의 결과를 튜플로 반환한다', () async {
        final result = await TupleWaitFuture.wait2(
          Future.value(1),
          Future.value('hello'),
        );
        expect(result.$1, 1);
        expect(result.$2, 'hello');
      });

      test('비동기 Future도 올바르게 처리한다', () async {
        final result = await TupleWaitFuture.wait2(
          Future.delayed(const Duration(milliseconds: 10), () => 'a'),
          Future.delayed(const Duration(milliseconds: 20), () => 'b'),
        );
        expect(result.$1, 'a');
        expect(result.$2, 'b');
      });
    });

    group('wait3', () {
      test('세 Future의 결과를 튜플로 반환한다', () async {
        final result = await TupleWaitFuture.wait3(
          Future.value(1),
          Future.value(2.0),
          Future.value('three'),
        );
        expect(result.$1, 1);
        expect(result.$2, 2.0);
        expect(result.$3, 'three');
      });
    });

    group('wait4', () {
      test('네 Future의 결과를 튜플로 반환한다', () async {
        final result = await TupleWaitFuture.wait4(
          Future.value(1),
          Future.value(2),
          Future.value(3),
          Future.value(4),
        );
        expect(result.$1, 1);
        expect(result.$2, 2);
        expect(result.$3, 3);
        expect(result.$4, 4);
      });
    });

    group('wait5', () {
      test('다섯 Future의 결과를 튜플로 반환한다', () async {
        final result = await TupleWaitFuture.wait5(
          Future.value(1),
          Future.value(2),
          Future.value(3),
          Future.value(4),
          Future.value(5),
        );
        expect(result.$1, 1);
        expect(result.$2, 2);
        expect(result.$3, 3);
        expect(result.$4, 4);
        expect(result.$5, 5);
      });
    });

    group('wait6', () {
      test('여섯 Future의 결과를 튜플로 반환한다', () async {
        final result = await TupleWaitFuture.wait6(
          Future.value(1),
          Future.value(2),
          Future.value(3),
          Future.value(4),
          Future.value(5),
          Future.value(6),
        );
        expect(result.$1, 1);
        expect(result.$2, 2);
        expect(result.$3, 3);
        expect(result.$4, 4);
        expect(result.$5, 5);
        expect(result.$6, 6);
      });
    });

    group('wait7', () {
      test('일곱 Future의 결과를 튜플로 반환한다', () async {
        final result = await TupleWaitFuture.wait7(
          Future.value(1),
          Future.value(2),
          Future.value(3),
          Future.value(4),
          Future.value(5),
          Future.value(6),
          Future.value(7),
        );
        expect(result.$1, 1);
        expect(result.$2, 2);
        expect(result.$3, 3);
        expect(result.$4, 4);
        expect(result.$5, 5);
        expect(result.$6, 6);
        expect(result.$7, 7);
      });
    });
  });
}
