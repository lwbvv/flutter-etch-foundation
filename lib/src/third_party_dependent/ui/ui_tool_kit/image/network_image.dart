import 'package:flutter/material.dart';

class ImageFilter {
  final ColorFilter color;

  const ImageFilter(this.color);

  factory ImageFilter.mono() {
    return ImageFilter(ColorFilter.mode(Colors.grey, BlendMode.saturation));
  }
}

sealed class ImageRadius {}

class CircleImage implements ImageRadius {}

class RoundImage implements ImageRadius {
  static const double defaultRadius = 5.0;
  final BorderRadiusGeometry borderRadius;

  const RoundImage(this.borderRadius);

  factory RoundImage.all({double radius = defaultRadius}) {
    return RoundImage(BorderRadius.all(Radius.circular(radius)));
  }

  factory RoundImage.top({double radius = defaultRadius}) {
    return RoundImage(BorderRadius.vertical(top: Radius.circular(radius)));
  }

  factory RoundImage.bottom({double radius = defaultRadius}) {
    return RoundImage(BorderRadius.vertical(bottom: Radius.circular(radius)));
  }
}

// Todo: Disk Caching 및 다른 로직들 추가
class NetImage extends StatelessWidget {
  const NetImage(
    this.src, {
    super.key,
    this.scale = 1.0,
    this.frameBuilder,
    this.loadingBuilder,
    this.errorBuilder,
    this.semanticLabel,
    this.excludeFromSemantics = false,
    this.width,
    this.height,
    this.color,
    this.opacity,
    this.colorBlendMode,
    this.fit,
    this.alignment = Alignment.center,
    this.repeat = ImageRepeat.noRepeat,
    this.centerSlice,
    this.matchTextDirection = false,
    this.gaplessPlayback = false,
    this.filterQuality = FilterQuality.medium,
    this.isAntiAlias = false,
    this.headers,
    this.cacheWidth,
    this.cacheHeight,
    this.webHtmlElementStrategy = WebHtmlElementStrategy.never,
    this.ratio,
    this.radius,
    this.filter,
    this.border,
  });

  // Image class variable
  final String src;
  final double scale;
  final ImageFrameBuilder? frameBuilder;
  final ImageLoadingBuilder? loadingBuilder;
  final ImageErrorWidgetBuilder? errorBuilder;
  final String? semanticLabel;
  final bool excludeFromSemantics;
  final double? width;
  final double? height;
  final Color? color;
  final Animation<double>? opacity;
  final BlendMode? colorBlendMode;
  final BoxFit? fit;
  final AlignmentGeometry alignment;
  final ImageRepeat repeat;
  final Rect? centerSlice;
  final bool matchTextDirection;
  final bool gaplessPlayback;
  final FilterQuality filterQuality;
  final bool isAntiAlias;
  final Map<String, String>? headers;
  final int? cacheWidth;
  final int? cacheHeight;
  final WebHtmlElementStrategy webHtmlElementStrategy;

  /// Custom

  final double? ratio;

  // type: null = Rect, RoundImage, CircleImage
  final ImageRadius? radius;

  /// 이미지에 필터를 적용하고 싶을 때 사용
  final ImageFilter? filter;

  final Border? border;

  @override
  Widget build(BuildContext context) {
    if (radius is CircleImage) {
      return _buildCircleLayout();
    }

    final RoundImage? roundImage = radius as RoundImage?;

    return _buildRectLayout(context, roundImage?.borderRadius);
  }

  Widget _buildCircleLayout() {
    return SizedBox(
      height: height,
      width: width,
      child: AspectRatio(
        aspectRatio: 1.0,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return __buildWrapper(
              (filter != null
                  ? ColorFiltered(
                    colorFilter: filter!.color,
                    child: ClipOval(child: __buildImage(context)),
                  )
                  : ClipOval(child: __buildImage(context))),
              borderRadius: BorderRadius.circular(constraints.maxHeight / 2),
            );
          },
        ),
      ),
    );
  }

  Widget _buildRectLayout(BuildContext context, BorderRadiusGeometry? radius) {
    Widget child(BuildContext context) {
      return __buildWrapper(
        ClipRRect(
          borderRadius: radius ?? BorderRadius.zero,
          child:
              filter != null
                  ? ColorFiltered(
                    colorFilter: filter!.color,
                    child: __buildImage(context),
                  )
                  : __buildImage(context),
        ),
        borderRadius: radius,
      );
    }

    return ratio != null
        ? AspectRatio(
          aspectRatio: ratio!,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return child(context);
            },
          ),
        )
        : child(context);
  }

  Widget __buildWrapper(Widget child, {BorderRadiusGeometry? borderRadius}) {
    return Container(
      decoration: BoxDecoration(border: border, borderRadius: borderRadius),
      child: child,
    );
  }

  Widget __buildImage(BuildContext context) {
    return Image.network(
      src,
      key: key,
      scale: scale,
      frameBuilder: frameBuilder,
      loadingBuilder: loadingBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      filterQuality: filterQuality,
      isAntiAlias: isAntiAlias,
      headers: headers,
      // cacheWidth: cacheHeight ?? cachedSize(width, context),
      // cacheHeight: cacheHeight ?? cachedSize(height, context),
      webHtmlElementStrategy: webHtmlElementStrategy,
    );
  }

  // devicePixelRatio = 물리 해상도 / 논리 해상도 값 (면적 비교 x, 가로, 세로 배율 비교)
  // eg. 아이폰 레티나 (1170 * 2532)px / 논리 픽셀 (390 * 844)dp = 3.0
  int? cachedSize(double? size, BuildContext context) {
    return size != null
        ? (size * MediaQuery.of(context).devicePixelRatio).toInt()
        : null;
  }
}
