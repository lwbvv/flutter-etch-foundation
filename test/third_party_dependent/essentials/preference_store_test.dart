import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/preference_store/preference_store.dart';
import 'package:flutter_etch_foundation/src/third_party_dependent/essentials/preference_store/store_key.dart';
import 'package:flutter_etch_foundation/src/pure/essential/model/encodable.dart';

// 테스트용 키 구현체
class _IntKey implements PreferenceStoreIntValueKey {
  @override
  final String name;
  _IntKey(this.name);
}

class _BoolKey implements PreferenceStoreBoolValueKey {
  @override
  final String name;
  _BoolKey(this.name);
}

class _StringKey implements PreferenceStoreStringValueKey {
  @override
  final String name;
  _StringKey(this.name);
}

class _ObjectKey implements PreferenceStoreObjectValueKey {
  @override
  final String name;
  _ObjectKey(this.name);
}

// 테스트용 Encodable 구현체
class _TestObject implements Encodable {
  final String value;
  final int count;

  _TestObject({required this.value, required this.count});

  factory _TestObject.fromJson(Map<String, dynamic> json) {
    return _TestObject(value: json['value'] as String, count: json['count'] as int);
  }

  @override
  Map<String, dynamic> toJson() => {'value': value, 'count': count};
}

void main() {
  late PreferenceStore store;

  final intKey = _IntKey('test_int');
  final boolKey = _BoolKey('test_bool');
  final stringKey = _StringKey('test_string');
  final objectKey = _ObjectKey('test_object');

  final allKeys = [intKey.name, boolKey.name, stringKey.name, objectKey.name];

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    store = PreferenceStore(prefs: prefs, allKeys: allKeys);
  });

  group('PreferenceStore', () {
    group('Int', () {
      test('setInt 후 getInt로 값을 읽는다', () async {
        await store.setInt(intKey, 42);
        expect(store.getInt(intKey), 42);
      });

      test('저장 전 getInt는 null을 반환한다', () {
        expect(store.getInt(intKey), null);
      });

      test('removeInt 후 getInt는 null을 반환한다', () async {
        await store.setInt(intKey, 10);
        await store.removeInt(intKey);
        expect(store.getInt(intKey), null);
      });

      test('값을 덮어쓸 수 있다', () async {
        await store.setInt(intKey, 1);
        await store.setInt(intKey, 2);
        expect(store.getInt(intKey), 2);
      });
    });

    group('Bool', () {
      test('setBool 후 getBool로 값을 읽는다', () async {
        await store.setBool(boolKey, true);
        expect(store.getBool(boolKey), true);
      });

      test('false 저장도 동작한다', () async {
        await store.setBool(boolKey, false);
        expect(store.getBool(boolKey), false);
      });

      test('저장 전 getBool은 null을 반환한다', () {
        expect(store.getBool(boolKey), null);
      });

      test('removeBool 후 getBool은 null을 반환한다', () async {
        await store.setBool(boolKey, true);
        await store.removeBool(boolKey);
        expect(store.getBool(boolKey), null);
      });
    });

    group('String', () {
      test('setString 후 getString으로 값을 읽는다', () async {
        await store.setString(stringKey, 'hello');
        expect(store.getString(stringKey), 'hello');
      });

      test('저장 전 getString은 null을 반환한다', () {
        expect(store.getString(stringKey), null);
      });

      test('빈 문자열도 저장할 수 있다', () async {
        await store.setString(stringKey, '');
        expect(store.getString(stringKey), '');
      });

      test('removeString 후 getString은 null을 반환한다', () async {
        await store.setString(stringKey, 'value');
        await store.removeString(stringKey);
        expect(store.getString(stringKey), null);
      });

      test('특수문자 포함 문자열도 저장된다', () async {
        const special = '한국어 テスト 🎉 "quoted"';
        await store.setString(stringKey, special);
        expect(store.getString(stringKey), special);
      });
    });

    group('Object', () {
      test('setObject 후 getObject로 값을 읽는다', () async {
        final obj = _TestObject(value: 'test', count: 5);
        await store.setObject(objectKey, obj);

        final restored = await store.getObject<_TestObject>(
          objectKey,
          _TestObject.fromJson,
        );

        expect(restored, isNotNull);
        expect(restored!.value, 'test');
        expect(restored.count, 5);
      });

      test('저장 전 getObject는 null을 반환한다', () async {
        final result = await store.getObject<_TestObject>(
          objectKey,
          _TestObject.fromJson,
        );
        expect(result, null);
      });

      test('removeObject 후 getObject는 null을 반환한다', () async {
        await store.setObject(objectKey, _TestObject(value: 'v', count: 1));
        await store.removeObject(objectKey);
        final result = await store.getObject<_TestObject>(objectKey, _TestObject.fromJson);
        expect(result, null);
      });

      test('setRawObject로도 저장할 수 있다', () async {
        await store.setRawObject(objectKey, {'key': 'raw_value', 'num': 99});
        final result = await store.getObject<Map<String, dynamic>>(
          objectKey,
          (json) => json,
        );
        expect(result, isNotNull);
        expect(result!['key'], 'raw_value');
        expect(result['num'], 99);
      });
    });

    group('removeAll', () {
      test('removeAll 후 모든 키의 값이 지워진다', () async {
        await store.setInt(intKey, 1);
        await store.setBool(boolKey, true);
        await store.setString(stringKey, 'hi');

        await store.removeAll();

        expect(store.getInt(intKey), null);
        expect(store.getBool(boolKey), null);
        expect(store.getString(stringKey), null);
      });

      test('빈 상태에서 removeAll을 호출해도 에러가 없다', () async {
        expect(() => store.removeAll(), returnsNormally);
      });
    });
  });
}
