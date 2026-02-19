import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/extension/string_extension.dart';

void main() {
  group('StringExtension.splitIncludingToken', () {
    test('토큰이 없으면 전체 문자열을 하나의 조각으로 반환한다', () {
      expect('hello world'.splitIncludingToken([]), ['hello world']);
    });

    test('단일 토큰 분리 - 시작에 있는 경우', () {
      final result = 'showmethemoney'.splitIncludingToken(['show']);
      expect(result, ['show', 'methemoney']);
    });

    test('단일 토큰 분리 - 중간에 있는 경우', () {
      final result = 'show me the money'.splitIncludingToken(['the']);
      expect(result, ['show me ', 'the', ' money']);
    });

    test('단일 토큰 분리 - 끝에 있는 경우', () {
      final result = 'show me the money'.splitIncludingToken(['money']);
      expect(result, ['show me the ', 'money']);
    });

    test('여러 토큰을 순서대로 분리한다', () {
      final result = 'show me the money'.splitIncludingToken(['ow', 'the']);
      expect(result, ['sh', 'ow', ' me ', 'the', ' money']);
    });

    test('토큰이 문자열에 없으면 무시된다', () {
      final result = 'hello world'.splitIncludingToken(['xyz']);
      expect(result, ['hello world']);
    });

    test('일부 토큰만 존재하는 경우', () {
      final result = 'hello world'.splitIncludingToken(['hello', 'xyz']);
      expect(result, ['hello', ' world']);
    });

    test('빈 문자열에 토큰을 분리하면 빈 결과를 반환한다', () {
      final result = ''.splitIncludingToken(['token']);
      expect(result, []);
    });

    test('연속된 토큰도 처리한다', () {
      final result = 'abcabc'.splitIncludingToken(['ab', 'ab']);
      expect(result, ['ab', 'c', 'ab', 'c']);
    });

    test('토큰 자체로만 이루어진 문자열', () {
      final result = 'hello'.splitIncludingToken(['hello']);
      expect(result, ['hello']);
    });
  });
}
