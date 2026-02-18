extension StringExtension on String {
  /// 토큰을 중심으로 텍스트 분할
  /// eg.
  /// base text 'show me the money'
  /// tokens ['ow', 'the']
  /// result ['sh', 'ow', ' me ', 'the', ' money']
  List<String> splitIncludingToken(List<String> splitTokens) {
    final List<String> result = [];

    int currentIndex = 0;

    for (final token in splitTokens) {
      final index = indexOf(token, currentIndex);

      if (index == -1) continue;

      // 이전 일반 텍스트 추가
      if (index > currentIndex) {
        result.add(substring(currentIndex, index));
      }

      // 토큰 추가
      result.add(token);

      // 다음 시작 위치 갱신
      currentIndex = index + token.length;
    }

    // 마지막 텍스트 조각 추가
    if (currentIndex < length) {
      result.add(substring(currentIndex));
    }

    return result;
  }
}