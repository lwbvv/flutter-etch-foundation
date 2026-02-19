import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/essential/util/extension/formatted_currency.dart';

void main() {
  group('Formatter (double.toFormattedCurrency)', () {
    group('기본 포맷팅', () {
      test('1000은 1,000으로 포맷된다', () {
        expect(1000.0.toFormattedCurrency(), '1,000.0');
      });

      test('1234567은 1,234,567로 포맷된다', () {
        expect(1234567.0.toFormattedCurrency(), '1,234,567.0');
      });

      test('999 이하는 구분자 없이 포맷된다', () {
        expect(999.0.toFormattedCurrency(), '999.0');
      });

      test('0은 0으로 포맷된다', () {
        expect(0.0.toFormattedCurrency(), '0.0');
      });
    });

    group('음수', () {
      test('음수에는 - 부호가 붙는다', () {
        expect((-1234.5).toFormattedCurrency(), '-1,234.5');
      });

      test('-0.5는 올바르게 포맷된다', () {
        expect((-0.5).toFormattedCurrency(), '-0.5');
      });
    });

    group('precision', () {
      test('precision: 2로 소수점 2자리까지 표시한다', () {
        expect(1234.5678.toFormattedCurrency(precision: 2), '1,234.57');
      });

      test('precision: 0으로 정수만 표시한다', () {
        expect(1234.5.toFormattedCurrency(precision: 0), '1,235');
      });

      test('precision: 3으로 소수점 3자리까지 표시한다', () {
        expect(1.0.toFormattedCurrency(precision: 3), '1.000');
      });
    });

    group('isTrimFractionLastZero', () {
      test('소수점 뒤 0을 제거한다', () {
        expect(1234.0.toFormattedCurrency(isTrimFractionLastZero: true), '1,234');
      });

      test('소수점 유효자리는 유지한다', () {
        expect(1234.5.toFormattedCurrency(isTrimFractionLastZero: true), '1,234.5');
      });

      test('precision + trim 조합', () {
        expect(
          1000.0.toFormattedCurrency(precision: 2, isTrimFractionLastZero: true),
          '1,000',
        );
      });

      test('1.50에서 trailing zero 제거', () {
        expect(
          1.5.toFormattedCurrency(precision: 2, isTrimFractionLastZero: true),
          '1.5',
        );
      });
    });

    group('커스텀 구분자', () {
      test('구분자를 변경할 수 있다', () {
        expect(1000.0.toFormattedCurrency(separator: '.'), '1.000.0');
      });

      test('소수점 구분자를 변경할 수 있다', () {
        expect(1234.5.toFormattedCurrency(decimalSeparator: ','), '1,234,5');
      });

      test('separateCount를 변경할 수 있다', () {
        expect(100000.0.toFormattedCurrency(separateCount: 4), '10,0000.0');
      });
    });

    group('소수점 처리', () {
      test('소수점 있는 수', () {
        expect(1.5.toFormattedCurrency(), '1.5');
      });

      test('0.1은 올바르게 포맷된다', () {
        expect(0.1.toFormattedCurrency(), '0.1');
      });
    });
  });

  group('FormatterString (String.toFormattedCurrency)', () {
    test('숫자 문자열을 포맷한다', () {
      expect('1234.5'.toFormattedCurrency(), '1,234.5');
    });

    test('숫자가 아닌 문자열은 그대로 반환한다', () {
      expect('invalid'.toFormattedCurrency(), 'invalid');
    });

    test('빈 문자열은 그대로 반환한다', () {
      expect(''.toFormattedCurrency(), '');
    });

    test('정수 문자열 포맷', () {
      expect('1000000'.toFormattedCurrency(), '1,000,000.0');
    });

    test('음수 문자열 포맷', () {
      expect('-5000'.toFormattedCurrency(), '-5,000.0');
    });

    test('precision 옵션 적용', () {
      expect('1234.5678'.toFormattedCurrency(precision: 2), '1,234.57');
    });
  });
}
