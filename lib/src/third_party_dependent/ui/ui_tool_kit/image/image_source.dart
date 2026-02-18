import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_source.freezed.dart';

@freezed
sealed class ImageSource with _$ImageSource {
  const ImageSource._();

  const factory ImageSource.network(String url, {String? blurHash}) = Network;

  const factory ImageSource.local(String path) = Local;

  const factory ImageSource.bytes(Uint8List bytes) = Bytes;
}