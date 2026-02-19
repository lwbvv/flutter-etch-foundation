import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/identifier_equatable.dart';

class _Item extends IdentifierEquatable<int> {
  final String name;
  _Item({required super.id, required this.name});
}

class _OtherItem extends IdentifierEquatable<int> {
  _OtherItem({required super.id});
}

void main() {
  group('IdentifierEquatable', () {
    group('동등성 (==)', () {
      test('같은 id를 가진 동일 타입 인스턴스는 같다', () {
        final a = _Item(id: 1, name: 'A');
        final b = _Item(id: 1, name: 'B');
        expect(a, equals(b));
      });

      test('다른 id를 가진 동일 타입 인스턴스는 다르다', () {
        final a = _Item(id: 1, name: 'A');
        final b = _Item(id: 2, name: 'A');
        expect(a, isNot(equals(b)));
      });

      test('같은 id라도 타입이 다르면 같지 않다', () {
        final item = _Item(id: 1, name: 'A');
        final other = _OtherItem(id: 1);
        expect(item, isNot(equals(other)));
      });

      test('자기 자신과 identical하면 같다', () {
        final a = _Item(id: 1, name: 'A');
        expect(a, equals(a));
      });

      test('IdentifierEquatable이 아닌 객체와는 같지 않다', () {
        final a = _Item(id: 1, name: 'A');
        expect(a == 'not an item', false);
      });
    });

    group('hashCode', () {
      test('같은 id는 같은 hashCode를 가진다', () {
        final a = _Item(id: 5, name: 'A');
        final b = _Item(id: 5, name: 'B');
        expect(a.hashCode, b.hashCode);
      });

      test('다른 id는 일반적으로 다른 hashCode를 가진다', () {
        final a = _Item(id: 1, name: 'A');
        final b = _Item(id: 2, name: 'A');
        expect(a.hashCode, isNot(b.hashCode));
      });
    });

    group('컬렉션에서의 활용', () {
      test('같은 id의 아이템은 Set에서 중복으로 처리된다', () {
        final items = {
          _Item(id: 1, name: 'first'),
          _Item(id: 1, name: 'second'),
          _Item(id: 2, name: 'third'),
        };
        expect(items.length, 2);
      });

      test('id로 Map 키 조회가 가능하다', () {
        final map = {_Item(id: 10, name: 'A'): 'value'};
        expect(map[_Item(id: 10, name: 'B')], 'value');
      });
    });

    group('String id', () {
      _Item buildStringIdItem(String id) => _Item(id: id.hashCode, name: id);

      test('문자열 해시 기반 id도 동작한다', () {
        final a = buildStringIdItem('abc');
        final b = buildStringIdItem('abc');
        expect(a, equals(b));
      });
    });
  });
}
