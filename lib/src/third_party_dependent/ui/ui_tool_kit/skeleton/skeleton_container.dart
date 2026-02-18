import 'package:flutter/material.dart';

class SkeletonContainer extends StatelessWidget {
  final double? height;
  final double? width;
  final BoxBorder? border;
  final BorderRadiusGeometry? borderRadius;

  const SkeletonContainer({
    super.key,
    this.height,
    this.width,
    this.border,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: key,
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.05),
        border: border,
        borderRadius: borderRadius,
      ),
    );
  }
}
