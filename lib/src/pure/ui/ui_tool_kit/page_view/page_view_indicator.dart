import 'package:flutter/material.dart';

import 'extension.dart';

class PageViewIndicator extends StatefulWidget {
  final PageController _pageController;

  final int _initialPageOffset;
  final int _pageLength;

  final IndicatorStyle _style;

  const PageViewIndicator({
    super.key,
    required PageController pageController,
    required int initialPageOffset,
    required int pageLength,
    required IndicatorStyle style,
  }) : _pageController = pageController,
       _initialPageOffset = initialPageOffset,
       _pageLength = pageLength,
       _style = style;

  @override
  State<PageViewIndicator> createState() => PageViewIndicatorState(
    pageController: _pageController,
    initialPageOffset: _initialPageOffset,
    pageLength: _pageLength,
    style: _style,
  );
}

class PageViewIndicatorState extends State<PageViewIndicator> {
  final PageController _pageController;

  final IndicatorStyle _style;

  int _pageLength;
  int _currentPageIndex;

  PageViewIndicatorState({
    required PageController pageController,
    required int initialPageOffset,
    required int pageLength,
    required IndicatorStyle style,
  }) : _pageController = pageController,
        _currentPageIndex = initialPageOffset,
       _pageLength = pageLength,
       _style = style;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(_updatePage);
  }

  @override
  void dispose() {
    _pageController.removeListener(_updatePage);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: _style.padding,
      decoration: BoxDecoration(
        color: _style.fillColor,
        border: _style.border,
        borderRadius: _style.borderRadius,
      ),
      child: Wrap(
        spacing: _style.spacing,
        children: List<Widget>.generate(_pageLength, (index) {
          if (_currentPageIndex == index) {
            return Container(
              height: _style.selectedStyle.height,
              width: _style.selectedStyle.width,
              decoration: BoxDecoration(
                color: _style.selectedStyle.fillColor,
                border: _style.selectedStyle.border,
                borderRadius: _style.selectedStyle.borderRadius,
              ),
            );
          }
          return Container(
            height: _style.normalStyle.height,
            width: _style.normalStyle.width,
            decoration: BoxDecoration(
              color: _style.normalStyle.fillColor,
              border: _style.normalStyle.border,
              borderRadius: _style.normalStyle.borderRadius,
            ),
          );
        }),
      ),
    );
  }

  updatePageLength(int pageLength) {
    setState(() {
      _pageLength = pageLength;
    });
  }

  _updatePage() {
    if (_pageController.isPaging(currentPageIndex: _currentPageIndex, length: _pageLength)) {
      return;
    }

    setState(() {
      _currentPageIndex = _pageController.page?.toInt() ?? _currentPageIndex;
    });
  }
}

class IndicatorStyle {
  final IndicatorDotStyle selectedStyle;
  final IndicatorDotStyle normalStyle;

  final Color fillColor;
  final Border? border;
  final BorderRadiusGeometry? borderRadius;

  final double spacing;
  final EdgeInsetsGeometry? padding;

  IndicatorStyle({
    required this.selectedStyle,
    required this.normalStyle,
    required this.fillColor,
    required this.spacing,
    required this.padding,
    this.border,
    this.borderRadius,
  });
}

class IndicatorDotStyle {
  final double width;
  final double height;
  final Color fillColor;
  final Border? border;
  final BorderRadiusGeometry? borderRadius;

  IndicatorDotStyle({
    required this.width,
    required this.height,
    required this.fillColor,
    required this.border,
    required this.borderRadius,
  });

  factory IndicatorDotStyle.circle({
    required double diameter,
    required Color fillColor,
    Border? border,
  }) {
    return IndicatorDotStyle(
      width: diameter,
      height: diameter,
      fillColor: fillColor,
      border: border,
      borderRadius: BorderRadius.all(Radius.circular(diameter / 2)),
    );
  }

  factory IndicatorDotStyle.oval({
    required double height,
    required double width,
    required Color fillColor,
    Border? border,
  }) {
    return IndicatorDotStyle(
      width: width,
      height: height,
      fillColor: fillColor,
      border: border,
      borderRadius: BorderRadius.all(Radius.circular(height / 2)),
    );
  }
}
