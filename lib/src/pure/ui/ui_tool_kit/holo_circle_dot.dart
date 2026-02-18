import 'package:flutter/material.dart';

class HoloCircleDotWidget extends StatelessWidget {
  final Color color;
  final double size;
  final Widget? child;

  const HoloCircleDotWidget({
    super.key,
    required this.color,
    required this.size,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size),
      ),
      height: size,
      width: size,
      child: child,
    );
  }
}
