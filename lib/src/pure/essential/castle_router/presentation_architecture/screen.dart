import 'package:flutter/material.dart';

import 'controller.dart';

abstract class Screen<C extends Controller> implements Widget {
  final C controller;

  Screen({required this.controller});
}

mixin ScreenWidthLimiter {
  double getLimitedScreenWidth(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    // 데모앱에서 테스트할 때 이미지가 너무 커져서 테스트하기 번거오룬 이슈 해결
    return screenWidth > 600 ? 600 : screenWidth;
  }
}