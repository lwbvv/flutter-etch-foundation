import 'dart:math' as math;

import 'package:flutter/material.dart';


extension HexColor on Color {
  /// Converts this [Color] to a hex string.
  ///
  /// Returns a string in the format `#AARRGGBB` by default.
  /// If [leadingHashSign] is false, the hash sign is omitted.
  ///
  /// Works even if [a], [r], [g], [b] are in the range `0.0–1.0` (double).
  String toHex({bool leadingHashSign = true}) {
    int toInt(double v) => (v.clamp(0.0, 1.0) * 255).round();

    final buffer = StringBuffer();
    if (leadingHashSign) buffer.write('#');
    buffer
      ..write(toInt(a).toRadixString(16).padLeft(2, '0'))
      ..write(toInt(r).toRadixString(16).padLeft(2, '0'))
      ..write(toInt(g).toRadixString(16).padLeft(2, '0'))
      ..write(toInt(b).toRadixString(16).padLeft(2, '0'));
    return buffer.toString().toUpperCase();
  }

  String toRgba({bool leadingHashSign = true}) {
    // 1. 먼저 ARGB 8자리 문자열을 만듦
    // 투명할 때 6자리가 나오기 때문에 0으로 채워줌
    String argb = toARGB32().toRadixString(16).padLeft(8, '0');

    // 2. 뒤의 6자리(RRGGBB) + 앞의 2자리(AA) 순으로 합침
    String rgba = argb.substring(2) + argb.substring(0, 2);

    if (leadingHashSign) {
      return '#$rgba';
    }

    return rgba;
  }
}

extension ContrastColor on Color {
  /// Returns the contrast ratio between this color and [other]
  /// based on the WCAG 2.0 formula:
  ///   (L1 + 0.05) / (L2 + 0.05)
  /// where L1 is the lighter luminance.
  double contrastRatio(Color other) {
    final l1 = computeLuminance();
    final l2 = other.computeLuminance();
    final light = math.max(l1, l2);
    final dark = math.min(l1, l2);
    return (light + 0.05) / (dark + 0.05);
  }

  /// Returns either black or white depending on which provides
  /// better contrast against this background color.
  ///
  /// The [minContrast] parameter is currently unused in the final decision,
  /// as the function always returns the best-contrasting option
  /// (black or white).
  Color bestTextColor({double minContrast = 4.5}) {
    const black = Colors.black;
    const white = Colors.white;

    if (a < 0.5) {
      return black;
    }

    final cBlack = contrastRatio(black);
    final cWhite = contrastRatio(white);

    // Simply return the color with the better contrast ratio.
    // The previous logic for checking minContrast was redundant
    // as both branches did the same comparison.
    return cBlack >= cWhite ? black : white;
  }

  /// Returns the color from [candidates] that has the highest
  /// contrast ratio with this color.
  Color bestContrastFrom(List<Color> candidates) {
    assert(candidates.isNotEmpty);
    return candidates.reduce((a, b) =>
    contrastRatio(a) > contrastRatio(b) ? a : b);
  }
}