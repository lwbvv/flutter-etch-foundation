import 'package:flutter/material.dart';
import 'dart:math' as math;


// // ----------------------- 완성형 --------------------------- //
class SpokeLoadingIndicator extends StatefulWidget {
  final double size;
  final Color color;
  final int spokeCount;
  final Duration duration;

  const SpokeLoadingIndicator({
    super.key,
    this.size = 48.0,
    this.color = Colors.white,
    this.spokeCount = 8,
    this.duration = const Duration(milliseconds: 1000),
  });

  @override
  State<SpokeLoadingIndicator> createState() => _SpokeLoadingIndicatorState();
}

class _SpokeLoadingIndicatorState extends State<SpokeLoadingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _SpokePainter(
              progress: _controller.value,
              color: widget.color,
              spokeCount: widget.spokeCount,
            ),
          );
        },
      ),
    );
  }
}

class _SpokePainter extends CustomPainter {
  final double progress;
  final Color color;
  final int spokeCount;

  _SpokePainter({
    required this.progress,
    required this.color,
    required this.spokeCount,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final double radius = size.width / 2;

    // spoke의 모양은 원하는 모양의 값으로 세팅
    final double spokeLength = size.width * 0.15;
    final double spokeWidth = size.width * 0.06;

    final Paint paint =
        Paint()
          ..strokeCap = StrokeCap.round
          ..strokeWidth = spokeWidth;

    final double rotationIndex = (progress * spokeCount);

    for (int i = 0; i < spokeCount; i++) {
      final double angle = (2 * math.pi * i) / spokeCount;

      // 🔥 부드럽게 wrap-around
      double diff = (i - rotationIndex) % spokeCount;
      if (diff < 0) diff += spokeCount;

      double opacity = (1.0 - diff / spokeCount).clamp(0.0, 1.0);

      // 🔥 부드럽게 fade (선택사항)
      opacity = math.pow(opacity, 2).toDouble();

      paint.color = color.withValues(alpha: opacity);

      final Offset start = Offset(
        center.dx + (radius - spokeLength) * math.cos(angle),
        center.dy + (radius - spokeLength) * math.sin(angle),
      );
      final Offset end = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );

      canvas.drawLine(start, end, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SpokePainter oldDelegate) => true;
}

// ------------------------------- 끊기는 버전 ------------------- //
// class SpokeLoadingIndicatorTest extends StatefulWidget {
//   final double size;
//   final Color color;
//   final int spokeCount;
//   final Duration duration;
//
//   const SpokeLoadingIndicatorTest({
//     super.key,
//     this.size = 48.0,
//     this.color = Colors.white,
//     this.spokeCount = 12,
//     this.duration = const Duration(milliseconds: 1000),
//   });
//
//   @override
//   State<SpokeLoadingIndicatorTest> createState() =>
//       _SpokeLoadingIndicatorTestState();
// }
//
// class _SpokeLoadingIndicatorTestState extends State<SpokeLoadingIndicatorTest>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(vsync: this, duration: widget.duration)
//       ..repeat();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: widget.size,
//       height: widget.size,
//       child: AnimatedBuilder(
//         animation: _controller,
//         builder: (context, child) {
//           return CustomPaint(
//             painter: _SpokePainterTest(
//               progress: _controller.value,
//               color: widget.color,
//               spokeCount: widget.spokeCount,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
// class _SpokePainterTest extends CustomPainter {
//   final double progress;
//   final Color color;
//   final int spokeCount;
//
//   _SpokePainterTest({
//     required this.progress,
//     required this.color,
//     required this.spokeCount,
//   });
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final center = size.center(Offset.zero);
//     final double radius = size.width / 2;
//     final double spokeLength = size.width * 0.15;
//     final double spokeWidth = size.width * 0.06;
//     final Paint paint =
//         Paint()
//           ..strokeCap = StrokeCap.round
//           ..strokeWidth = spokeWidth;
//
//     final double rotationIndex = (progress * spokeCount);
//
//     for (int i = 0; i < spokeCount; i++) {
//       final double angle = (2 * math.pi * i) / spokeCount;
//
//       // 현재 회전 인덱스 기준으로 밝기 조정
//       final double diff = (i - rotationIndex).abs();
//       double opacity = (1.0 - (diff / spokeCount) * 3).clamp(0.0, 1.0);
//
//       paint.color = color.withOpacity(opacity);
//
//       final Offset start = Offset(
//         center.dx + (radius - spokeLength) * math.cos(angle),
//         center.dy + (radius - spokeLength) * math.sin(angle),
//       );
//       final Offset end = Offset(
//         center.dx + radius * math.cos(angle),
//         center.dy + radius * math.sin(angle),
//       );
//
//       canvas.drawLine(start, end, paint);
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant _SpokePainter oldDelegate) => true;
// }

// ------------------------ 스핀 버전 ---------------- //
// class SpokeLoadingIndicator extends StatefulWidget {
//   final double size;
//   final Color color;
//   final int spokeCount;
//   final Duration duration;
//
//   const SpokeLoadingIndicator({
//     super.key,
//     this.size = 48.0,
//     this.color = Colors.white,
//     this.spokeCount = 8,
//     this.duration = const Duration(seconds: 1),
//   });
//
//   @override
//   State<SpokeLoadingIndicator> createState() => _SpokeLoadingIndicatorState();
// }
//
// class _SpokeLoadingIndicatorState extends State<SpokeLoadingIndicator>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(vsync: this, duration: widget.duration)
//       ..repeat();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final double spokeLength = widget.size * 0.2;
//     final double spokeWidth = widget.size * 0.05;
//
//     return SizedBox(
//       width: widget.size,
//       height: widget.size,
//       child: AnimatedBuilder(
//         animation: _controller,
//         builder: (context, child) {
//           return CustomPaint(
//             painter: _SpokePainter(
//               animationValue: _controller.value,
//               color: widget.color,
//               spokeCount: widget.spokeCount,
//               spokeLength: spokeLength,
//               spokeWidth: spokeWidth,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
// class _SpokePainter extends CustomPainter {
//   final double animationValue;
//   final Color color;
//   final int spokeCount;
//   final double spokeLength;
//   final double spokeWidth;
//
//   _SpokePainter({
//     required this.animationValue,
//     required this.color,
//     required this.spokeCount,
//     required this.spokeLength,
//     required this.spokeWidth,
//   });
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final Paint paint = Paint()
//       ..color = color
//       ..strokeCap = StrokeCap.round
//       ..strokeWidth = spokeWidth;
//
//     final center = size.center(Offset.zero);
//     final radius = size.width / 2;
//
//     final double rotation = 2 * math.pi * animationValue;
//
//     for (int i = 0; i < spokeCount; i++) {
//       final double angle = (2 * math.pi * i / spokeCount) + rotation;
//       final double opacity = (i + animationValue * spokeCount) % spokeCount / spokeCount;
//       final double effectiveOpacity = 1.0 - opacity.clamp(0.0, 1.0);
//
//       final Offset start = Offset(
//         center.dx + (radius - spokeLength) * math.cos(angle),
//         center.dy + (radius - spokeLength) * math.sin(angle),
//       );
//       final Offset end = Offset(
//         center.dx + radius * math.cos(angle),
//         center.dy + radius * math.sin(angle),
//       );
//
//       paint.color = color.withOpacity(effectiveOpacity);
//       canvas.drawLine(start, end, paint);
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant _SpokePainter oldDelegate) => true;
// }
