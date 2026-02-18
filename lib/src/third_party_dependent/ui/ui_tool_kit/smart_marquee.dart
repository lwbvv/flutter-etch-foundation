import 'package:flutter/material.dart' as material;
import 'package:marquee/marquee.dart';

import '../../../pure/ui/util/util.dart';

class SmartMarquee extends material.StatelessWidget {
  const SmartMarquee({
    super.key,
    required this.text,
    this.style,
    this.textScaleFactor,
    this.textDirection = material.TextDirection.ltr,
    this.scrollAxis = material.Axis.horizontal,
    this.crossAxisAlignment = material.CrossAxisAlignment.center,
    this.blankSpace = 0.0,
    this.velocity = 50.0,
    this.startAfter = Duration.zero,
    this.pauseAfterRound = Duration.zero,
    this.showFadingOnlyWhenScrolling = true,
    this.fadingEdgeStartFraction = 0.0,
    this.fadingEdgeEndFraction = 0.0,
    this.numberOfRounds,
    this.startPadding = 0.0,
    this.accelerationDuration = Duration.zero,
    this.accelerationCurve = material.Curves.decelerate,
    this.decelerationDuration = Duration.zero,
    this.decelerationCurve = material.Curves.decelerate,
    this.onDone,
  });

  final String text;
  final material.TextStyle? style;
  final double? textScaleFactor;
  final material.TextDirection textDirection;
  final material.Axis scrollAxis;
  final material.CrossAxisAlignment crossAxisAlignment;
  final double blankSpace;
  final double velocity;
  final Duration startAfter;
  final Duration pauseAfterRound;
  final bool showFadingOnlyWhenScrolling;
  final double fadingEdgeStartFraction;
  final double fadingEdgeEndFraction;
  final int? numberOfRounds;
  final double startPadding;
  final Duration accelerationDuration;
  final material.Curve accelerationCurve;
  final Duration decelerationDuration;
  final material.Curve decelerationCurve;
  final material.VoidCallback? onDone;

  @override
  material.Widget build(material.BuildContext context) {
    return material.LayoutBuilder(
      builder: (context, constraints) {
        final material.Size textSize =
            text.textSize(context, style: style ?? material.TextStyle());
        return textSize.width >= constraints.maxWidth
            ? material.SizedBox(
              height: textSize.height,
              child: Marquee(
                text: text,
                style: style,
                textScaleFactor: textScaleFactor,
                textDirection: textDirection,
                scrollAxis: scrollAxis,
                crossAxisAlignment: crossAxisAlignment,
                blankSpace: blankSpace,
                velocity: velocity,
                startAfter: startAfter,
                pauseAfterRound: pauseAfterRound,
                showFadingOnlyWhenScrolling: showFadingOnlyWhenScrolling,
                fadingEdgeStartFraction: fadingEdgeStartFraction,
                fadingEdgeEndFraction: fadingEdgeEndFraction,
                numberOfRounds: numberOfRounds,
                startPadding: startPadding,
                accelerationDuration: accelerationDuration,
                accelerationCurve: accelerationCurve,
                decelerationDuration: decelerationDuration,
                decelerationCurve: decelerationCurve,
                onDone: onDone,
              ),
            )
            : material.Text(
              text,
              style: style,
              overflow: material.TextOverflow.ellipsis,
            );
      },
    );
  }
}
