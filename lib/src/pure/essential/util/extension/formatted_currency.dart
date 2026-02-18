extension Formatter on double {
  /// 통화에 사용되는 숫자 포맷
  /// 심볼은 적용되지 않고 숫자만 적용된다
  String toFormattedCurrency({
    int separateCount = 3, // 구분자를 몇 자리수마다 찍어줄지
    String separator = ',', // separateCount마다 찍히는 점
    String decimalSeparator = '.', // 정수와 소수점 아래 자리 구분자
    int? precision, // 소수점 몇째 자리까지 표시할지 여부
    bool isTrimFractionLastZero = false, // 소수점 아래에서 필요 없는 0을 지울지 말지 여부
  }) {
    return _formatCurrencyLogic(
      toString(), // double을 string으로 변환하여 공통 로직 전달
      separateCount: separateCount,
      separator: separator,
      decimalSeparator: decimalSeparator,
      precision: precision,
      isTrimFractionLastZero: isTrimFractionLastZero,
    );
  }
}

extension FormatterString on String {
  /// 통화에 사용되는 숫자 포맷
  /// 심볼은 적용되지 않고 숫자만 적용된다
  String toFormattedCurrency({
    int separateCount = 3, // 구분자를 몇 자리수마다 찍어줄지
    String separator = ',', // separateCount마다 찍히는 점
    String decimalSeparator = '.', // 정수와 소수점 아래 자리 구분자
    int? precision, // 소수점 몇째 자리까지 표시할지 여부
    bool isTrimFractionLastZero = false, // 소수점 아래에서 필요 없는 0을 지울지 말지 여부
  }) {
    // String은 숫자가 아닐 수 있으므로 내부에서 tryParse 체크를 수행함
    return _formatCurrencyLogic(
      this,
      separateCount: separateCount,
      separator: separator,
      decimalSeparator: decimalSeparator,
      precision: precision,
      isTrimFractionLastZero: isTrimFractionLastZero,
    );
  }
}

/// 공통 로직을 처리하는 Private 함수
String _formatCurrencyLogic(
    String rawString, {
      required int separateCount,
      required String separator,
      required String decimalSeparator,
      required int? precision,
      required bool isTrimFractionLastZero,
    }) {
  // 1. 유효성 검사 및 Double 변환 (String 입력 대비)
  final double? numberValue = double.tryParse(rawString);
  if (numberValue == null) {
    return rawString;
  }

  // 2. 음수 처리 및 기본 문자열 확보
  final bool isNegativeNumber = numberValue < 0;
  // precision이 있으면 반올림 처리, 없으면 그대로 문자열 변환
  // String 입력일 경우에도 정확한 precision 처리를 위해 double 변환 후 처리가 안전함
  String numberString = precision == null
      ? numberValue.toString()
      : numberValue.toStringAsFixed(precision);

  // 음수 부호 제거 (마지막에 붙임)
  if (isNegativeNumber) {
    numberString = numberString.replaceAll('-', '');
  }

  // 3. 소수점 아래 0 제거 (Trim Logic)
  if (isTrimFractionLastZero) {
    List<String> splitDecimal = numberString.split('.');

    // 소수점이 있는 경우에만 로직 수행
    if (splitDecimal.length > 1) {
      final String fraction = splitDecimal.last;
      final List<String> fractionCharacters = fraction.runes
          .map((e) => String.fromCharCode(e))
          .toList(growable: true); // removeLast를 위해 growable: true

      // 뒤에서부터 0이 아닌 숫자가 나올 때까지 제거
      for (int i = fractionCharacters.length - 1; i >= 0; --i) {
        if (fractionCharacters[i] != '0') {
          break;
        }
        fractionCharacters.removeLast();
      }

      // 소수부과 완전히 비었으면 정수부만, 아니면 합침
      if (fractionCharacters.isEmpty) {
        numberString = splitDecimal.first;
      } else {
        numberString = '${splitDecimal.first}.${fractionCharacters.join('')}';
      }
    }
  }

  // 4. 구분자(Separator) 찍기
  List<String> dotSplitNumber = numberString.split('.');
  final List<String> integerPart = dotSplitNumber.first.runes
      .map((e) => String.fromCharCode(e))
      .toList(growable: false);

  var result = '';
  var count = 0;

  for (var index = integerPart.length - 1; index >= 0; index--) {
    result = integerPart[index] + result;
    ++count;

    if (index == 0) break;

    if (count == separateCount && integerPart.length > separateCount) {
      result = separator + result;
      count = 0;
    }
  }

  // 5. 소수부 연결
  if (dotSplitNumber.length == 2) {
    result = result + decimalSeparator + dotSplitNumber.last;
  }

  // 6. 음수 부호 복구
  if (isNegativeNumber) {
    return '-$result';
  }
  return result;
}