import 'package:flutter/material.dart';

extension IsPaging on PageController {
  double _offset(int length) {
    try {
      if (length < 1) {
        return 0;
      }

      var offset = page ?? initialPage.toDouble();
      return offset % length;
    } catch (e) {
      assert(false, e);
      return initialPage.toDouble();
    }
  }

  // 페이지를 넘기는 중인지 체크
  bool isPaging({required int currentPageIndex, required int length}) {
    double comparisonValue = (currentPageIndex - _offset(length)).abs();
    return comparisonValue % 1 != 0;
  }
}
