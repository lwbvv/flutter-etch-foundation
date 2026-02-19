import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/dispatcher.dart';

enum _TestEvent { eventA, eventB }

void main() {
  group('EventBroker', () {
    late EventBroker<_TestEvent, String> broker;

    setUp(() {
      broker = EventBroker<_TestEvent, String>();
    });

    group('register & dispatch', () {
      test('등록된 핸들러가 dispatch 시 호출된다', () {
        String? received;
        broker.register(_TestEvent.eventA, (msg) => received = msg);

        broker.dispatch(_TestEvent.eventA, 'hello');

        expect(received, 'hello');
      });

      test('다른 이벤트 키로 등록한 핸들러는 호출되지 않는다', () {
        bool called = false;
        broker.register(_TestEvent.eventB, (_) => called = true);

        broker.dispatch(_TestEvent.eventA, 'hello');

        expect(called, false);
      });

      test('같은 키로 재등록하면 마지막 핸들러로 대체된다', () {
        final received = <String>[];
        broker.register(_TestEvent.eventA, (msg) => received.add('first: $msg'));
        broker.register(_TestEvent.eventA, (msg) => received.add('second: $msg'));

        broker.dispatch(_TestEvent.eventA, 'test');

        expect(received, ['second: test']);
      });

      test('핸들러가 없는 키로 dispatch해도 에러가 발생하지 않는다', () {
        expect(
          () => broker.dispatch(_TestEvent.eventA, 'no handler'),
          returnsNormally,
        );
      });

      test('여러 이벤트 키에 각각 다른 핸들러를 등록할 수 있다', () {
        String? receivedA;
        String? receivedB;

        broker.register(_TestEvent.eventA, (msg) => receivedA = msg);
        broker.register(_TestEvent.eventB, (msg) => receivedB = msg);

        broker.dispatch(_TestEvent.eventA, 'for A');
        broker.dispatch(_TestEvent.eventB, 'for B');

        expect(receivedA, 'for A');
        expect(receivedB, 'for B');
      });
    });

    group('clear', () {
      test('clear 후에는 모든 핸들러가 제거된다', () {
        bool called = false;
        broker.register(_TestEvent.eventA, (_) => called = true);

        broker.clear();
        broker.dispatch(_TestEvent.eventA, 'test');

        expect(called, false);
      });

      test('clear 후에도 새로 등록하면 동작한다', () {
        broker.register(_TestEvent.eventA, (_) {});
        broker.clear();

        String? received;
        broker.register(_TestEvent.eventA, (msg) => received = msg);
        broker.dispatch(_TestEvent.eventA, 'after clear');

        expect(received, 'after clear');
      });
    });

    group('핸들러 에러 처리', () {
      test('핸들러에서 예외가 발생해도 broker가 죽지 않는다', () {
        broker.register(_TestEvent.eventA, (_) => throw Exception('handler error'));

        expect(
          () => broker.dispatch(_TestEvent.eventA, 'trigger'),
          returnsNormally,
        );
      });
    });

    group('int 키 타입', () {
      test('int 키로도 동작한다', () {
        final intBroker = EventBroker<int, String>();
        String? received;
        intBroker.register(1, (msg) => received = msg);
        intBroker.dispatch(1, 'int key');
        expect(received, 'int key');
      });
    });
  });
}
