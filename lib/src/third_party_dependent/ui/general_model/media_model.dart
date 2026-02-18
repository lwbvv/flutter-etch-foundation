import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../pure/essential/index.dart';

part 'media_model.freezed.dart';

@freezed
sealed class ThumbnailModel with _$ThumbnailModel {
  const factory ThumbnailModel.imageWithSrc({
    required String id,
    required String thumbnailSrc,
    required String originalSrc,
  }) = ImageModelWithSrc;

  const factory ThumbnailModel.videoWithSrc({
    required String id,
    required String thumbnailSrc,
    required String originalSrc,
    required Duration duration,
  }) = VideoModelWithSrc;

  const factory ThumbnailModel.imageWithBytes({
    required String id,
    required Uint8List thumbnailBytes,
  }) = ImageModelWithBytes;

  const factory ThumbnailModel.videoWithBytes({
    required String id,
    required Uint8List thumbnailBytes,
    required Duration duration,
  }) = VideoModelWithBytes;
}

extension ThumbnailModelX on ThumbnailModel {
  bool get isVideo => (this is VideoModelWithSrc) || (this is VideoModelWithBytes);

  int? get _durationSeconds {
    if (this is VideoModelWithSrc) {
      return (this as VideoModelWithSrc).duration.inSeconds;
    }
    if (this is VideoModelWithBytes) {
      return (this as VideoModelWithBytes).duration.inSeconds;
    }

    return null;
  }


  // Todo: 기본 포멧터에 기능 추가
  String get formattedDuration {
    final seconds = _durationSeconds;
    if (seconds == null) return '';

    return seconds.toFormatSecondsToMs;
  }
}