import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SkeletonWrapper extends StatelessWidget {
  final Widget child;
  final LinearGradient gradient;

  const SkeletonWrapper({
    super.key,
    required this.gradient,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      gradient: gradient,
      child: child,
    );
  }
}