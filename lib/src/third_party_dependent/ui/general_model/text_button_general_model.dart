import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'text_button_general_model.freezed.dart';

@Freezed(genericArgumentFactories: true)
abstract class TextButtonGeneralModel<T> with _$TextButtonGeneralModel<T> {
  const factory TextButtonGeneralModel({
    required String text,
    required Function(T) onTap,
  }) = _TextButtonGeneralModel;
}