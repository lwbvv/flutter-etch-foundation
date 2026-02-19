import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_etch_foundation/src/pure/ui/util/extension/color_extension.dart';

void main() {
  group('HexColor.toHex', () {
    test('불투명 흰색은 #FFFFFFFF를 반환한다', () {
      const color = Color(0xFFFFFFFF);
      expect(color.toHex(), '#FFFFFFFF');
    });

    test('불투명 검정은 #FF000000을 반환한다', () {
      const color = Color(0xFF000000);
      expect(color.toHex(), '#FF000000');
    });

    test('leadingHashSign: false이면 #이 없다', () {
      const color = Color(0xFF000000);
      expect(color.toHex(leadingHashSign: false), 'FF000000');
    });

    test('대문자로 반환된다', () {
      const color = Color(0xFFABCDEF);
      final hex = color.toHex();
      expect(hex, hex.toUpperCase());
    });

    test('빨강은 #FFFF0000이다', () {
      const color = Color(0xFFFF0000);
      expect(color.toHex(), '#FFFF0000');
    });

    test('반투명 파랑', () {
      const color = Color(0x800000FF);
      final hex = color.toHex();
      expect(hex, startsWith('#'));
      expect(hex.length, 9); // # + 8자리
    });
  });

  group('HexColor.toRgba', () {
    test('RGBA 포맷으로 변환된다', () {
      const color = Color(0xFFABCDEF);
      final rgba = color.toRgba();
      expect(rgba, startsWith('#'));
      expect(rgba.length, 9); // # + 8자리
    });

    test('leadingHashSign: false이면 #이 없다', () {
      const color = Color(0xFFFFFFFF);
      final rgba = color.toRgba(leadingHashSign: false);
      expect(rgba, isNot(startsWith('#')));
    });
  });

  group('ContrastColor.contrastRatio', () {
    test('흰색과 검정의 대비 비율은 최대값에 가깝다', () {
      const white = Color(0xFFFFFFFF);
      const black = Color(0xFF000000);
      final ratio = white.contrastRatio(black);
      expect(ratio, greaterThan(10.0));
    });

    test('같은 색의 대비 비율은 1.0이다', () {
      const color = Color(0xFF808080);
      final ratio = color.contrastRatio(color);
      expect(ratio, closeTo(1.0, 0.001));
    });
  });

  group('ContrastColor.bestTextColor', () {
    test('어두운 배경에서는 흰색 텍스트를 반환한다', () {
      const darkBackground = Color(0xFF000000);
      expect(darkBackground.bestTextColor(), Colors.white);
    });

    test('밝은 배경에서는 검정 텍스트를 반환한다', () {
      const lightBackground = Color(0xFFFFFFFF);
      expect(lightBackground.bestTextColor(), Colors.black);
    });

    test('투명한 색에서는 검정 텍스트를 반환한다 (a < 0.5)', () {
      const transparent = Color(0x00000000);
      expect(transparent.bestTextColor(), Colors.black);
    });
  });

  group('ContrastColor.bestContrastFrom', () {
    test('가장 대비가 높은 색을 반환한다', () {
      const background = Color(0xFF000000); // 검정 배경
      final candidates = [
        const Color(0xFF808080), // 회색
        const Color(0xFFFFFFFF), // 흰색
        const Color(0xFF0000FF), // 파랑
      ];
      final best = background.bestContrastFrom(candidates);
      expect(best, const Color(0xFFFFFFFF)); // 흰색이 가장 대비 높음
    });

    test('단일 후보 리스트는 그 색을 반환한다', () {
      const background = Color(0xFF000000);
      final best = background.bestContrastFrom([const Color(0xFFFF0000)]);
      expect(best, const Color(0xFFFF0000));
    });
  });
}
