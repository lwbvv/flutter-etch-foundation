import 'package:flutter/material.dart';

extension TextSize on String {
  /// 실제 그려지는 사이즈하고 조금 오차가 있을 수 있음
  /// 완벽한 사이즈를 필요로 하는 곳에서는 사용하지 마시길 바랍니다.
  Size textSize(
    BuildContext context, {
    required TextStyle style,
    int maxLines = 1,
    TextDirection textDirection = TextDirection.ltr,
  }) {
    final textPainter = TextPainter(
      text: TextSpan(text: this, style: style),
      maxLines: maxLines,
      textDirection: textDirection,
    )..layout();
    return textPainter.size;
  }
}
