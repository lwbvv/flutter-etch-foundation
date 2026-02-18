import 'package:flutter/material.dart';

final class AutoCenteringSliderBarStyle {
  AutoCenteringSliderBarStyle({required this.height, required this.decoration});

  final double height;
  final BoxDecoration decoration;

  factory AutoCenteringSliderBarStyle.defaultStyle() {
    return AutoCenteringSliderBarStyle(
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(2.0),
      ),
    );
  }
}

final class AutoCenteringSliderThumbStyle {
  AutoCenteringSliderThumbStyle({required this.size, required this.decoration});

  final Size size;
  final BoxDecoration decoration;

  factory AutoCenteringSliderThumbStyle.defaultStyle() {
    return AutoCenteringSliderThumbStyle(
      size: Size.square(36),
      decoration: BoxDecoration(
        color: const Color(0xFFE0E0E0), // 밝은 흰색/회색
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 4,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: const Color(0xFF6A6A6A), // 테두리 색상
          width: 4.0,
        ),
      ),
    );
  }
}

class AutoCenteringSlider extends StatefulWidget {
  const AutoCenteringSlider({
    super.key,
    this.onChanged,
    this.onEnd,
    this.minValue = -1,
    this.maxValue = 1,
    this.barStyle,
    this.thumbStyle,
  });

  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onEnd;

  final double minValue;
  final double maxValue;

  final AutoCenteringSliderBarStyle? barStyle;
  final AutoCenteringSliderThumbStyle? thumbStyle;

  @override
  State<AutoCenteringSlider> createState() => _AutoCenteringSliderState();
}

class _AutoCenteringSliderState extends State<AutoCenteringSlider> {
  // Thumb(손잡이)의 위치 정렬 값 (-1.0: 왼쪽 끝, 0.0: 중앙, 1.0: 오른쪽 끝)
  double _thumbAlignment = 0.0;

  // 현재 드래그 중인지 여부
  bool _isDragging = false;

  late final AutoCenteringSliderBarStyle _barStyle;
  late final AutoCenteringSliderThumbStyle _thumbStyle;

  @override
  void initState() {
    super.initState();

    _barStyle =
    widget.barStyle != null
        ? widget.barStyle!
        : AutoCenteringSliderBarStyle.defaultStyle();
    _thumbStyle =
    widget.thumbStyle != null
        ? widget.thumbStyle!
        : AutoCenteringSliderThumbStyle.defaultStyle();
  }

  @override
  Widget build(BuildContext context) {
    // 슬라이더의 전체 너비를 알기 위해 LayoutBuilder 사용
    return LayoutBuilder(
      builder: (context, constraints) {
        final double sliderWidth = constraints.maxWidth;

        return GestureDetector(
          // 드래그 시작 및 이동 시
          onPanUpdate: (details) {
            setState(() {
              _isDragging = true;
              double newAlignment =
                  (details.localPosition.dx / sliderWidth) * 2 - 1;
              _thumbAlignment = newAlignment.clamp(-1.0, 1.0);

              if (widget.onChanged != null) {
                widget.onChanged!(_calculateValue(_thumbAlignment));
              }
            });
          },
          // 드래그 종료 또는 취소 시 (터치를 뗐을 때)
          onPanEnd: (details) => _resetToCenter(),
          onPanCancel: () => _resetToCenter(),
          child: SizedBox(
            width: double.infinity,
            // 1. 전체 배경 트랙 디자인 (어두운 둥근 캡슐)
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 2. 중앙의 얇은 선 트랙
                Container(
                  height: _barStyle.height,
                  width: sliderWidth,
                  decoration: _barStyle.decoration,
                ),

                // 3. Thumb
                AnimatedAlign(
                  // 드래그 중일 때는 즉시 따라오고(duration: 0), 놓으면 부드럽게
                  duration:
                  _isDragging
                      ? Duration.zero
                      : const Duration(milliseconds: 300),
                  // 튕기는 듯한 자연스러운 복귀 애니메이션 커브
                  curve: Curves.easeOutBack,
                  alignment: Alignment(_thumbAlignment, 0.0),
                  child: Container(
                    width: _thumbStyle.size.width,
                    height: _thumbStyle.size.height,

                    // Thumb 디자인
                    decoration: _thumbStyle.decoration,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // 현재 위치를 기반으로 실제 값을 계산
  double _calculateValue(double alignment) {
    // 중앙값 = (최소 + 최대) / 2
    final double centerValue = (widget.minValue + widget.maxValue) / 2;
    // 범위의 절반 크기
    final double halfRange = (widget.maxValue - widget.minValue) / 2;

    // 현재 값 = 중앙값 + (위치(-1~1) * 절반크기)
    return centerValue + (alignment * halfRange);
  }

  // 중앙으로 복귀하는 함수
  void _resetToCenter() {
    setState(() {
      if (widget.onEnd != null) {
        widget.onEnd!(_calculateValue(_thumbAlignment));
      }

      // reset
      _isDragging = false;
      _thumbAlignment = 0.0; // 중앙으로 복귀
    });
  }
}
