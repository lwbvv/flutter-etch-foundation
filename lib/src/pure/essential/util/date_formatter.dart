import 'package:flutter/services.dart';

/// 숫자 입력 시 YYYY-MM-DD 자동 변환
class DateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text.replaceAll('-', ''); // 기존 '-' 제거
    if (text.length > 8) return oldValue; // 8자리 초과 입력 방지

    // Todo: 나중에 validation 처리
    // 첫자리 1 or 2, 둘째 0 or 9, 셋째 없음, 넷째 없음, 다섯째 0 or 1, 여섯째 0~3
    // for ((int index, String char) e in text.characters.indexed) {
    //   if (e.$1 == 0) {
    //     final
    //   }
    // }

    String formattedText = '';
    if (text.length >= 5) {
      formattedText = '${text.substring(0, 4)}-${text.substring(4, text.length > 6 ? 6 : text.length)}';
    } else {
      formattedText = text;
    }
    if (text.length > 6) {
      formattedText = '$formattedText-${text.substring(6)}';
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}