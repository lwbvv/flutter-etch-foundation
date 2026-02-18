// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ThumbnailModel implements DiagnosticableTreeMixin {

 String get id;
/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ThumbnailModelCopyWith<ThumbnailModel> get copyWith => _$ThumbnailModelCopyWithImpl<ThumbnailModel>(this as ThumbnailModel, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ThumbnailModel'))
    ..add(DiagnosticsProperty('id', id));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThumbnailModel&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ThumbnailModel(id: $id)';
}


}

/// @nodoc
abstract mixin class $ThumbnailModelCopyWith<$Res>  {
  factory $ThumbnailModelCopyWith(ThumbnailModel value, $Res Function(ThumbnailModel) _then) = _$ThumbnailModelCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$ThumbnailModelCopyWithImpl<$Res>
    implements $ThumbnailModelCopyWith<$Res> {
  _$ThumbnailModelCopyWithImpl(this._self, this._then);

  final ThumbnailModel _self;
  final $Res Function(ThumbnailModel) _then;

/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ThumbnailModel].
extension ThumbnailModelPatterns on ThumbnailModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ImageModelWithSrc value)?  imageWithSrc,TResult Function( VideoModelWithSrc value)?  videoWithSrc,TResult Function( ImageModelWithBytes value)?  imageWithBytes,TResult Function( VideoModelWithBytes value)?  videoWithBytes,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ImageModelWithSrc() when imageWithSrc != null:
return imageWithSrc(_that);case VideoModelWithSrc() when videoWithSrc != null:
return videoWithSrc(_that);case ImageModelWithBytes() when imageWithBytes != null:
return imageWithBytes(_that);case VideoModelWithBytes() when videoWithBytes != null:
return videoWithBytes(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ImageModelWithSrc value)  imageWithSrc,required TResult Function( VideoModelWithSrc value)  videoWithSrc,required TResult Function( ImageModelWithBytes value)  imageWithBytes,required TResult Function( VideoModelWithBytes value)  videoWithBytes,}){
final _that = this;
switch (_that) {
case ImageModelWithSrc():
return imageWithSrc(_that);case VideoModelWithSrc():
return videoWithSrc(_that);case ImageModelWithBytes():
return imageWithBytes(_that);case VideoModelWithBytes():
return videoWithBytes(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ImageModelWithSrc value)?  imageWithSrc,TResult? Function( VideoModelWithSrc value)?  videoWithSrc,TResult? Function( ImageModelWithBytes value)?  imageWithBytes,TResult? Function( VideoModelWithBytes value)?  videoWithBytes,}){
final _that = this;
switch (_that) {
case ImageModelWithSrc() when imageWithSrc != null:
return imageWithSrc(_that);case VideoModelWithSrc() when videoWithSrc != null:
return videoWithSrc(_that);case ImageModelWithBytes() when imageWithBytes != null:
return imageWithBytes(_that);case VideoModelWithBytes() when videoWithBytes != null:
return videoWithBytes(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id,  String thumbnailSrc,  String originalSrc)?  imageWithSrc,TResult Function( String id,  String thumbnailSrc,  String originalSrc,  Duration duration)?  videoWithSrc,TResult Function( String id,  Uint8List thumbnailBytes)?  imageWithBytes,TResult Function( String id,  Uint8List thumbnailBytes,  Duration duration)?  videoWithBytes,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ImageModelWithSrc() when imageWithSrc != null:
return imageWithSrc(_that.id,_that.thumbnailSrc,_that.originalSrc);case VideoModelWithSrc() when videoWithSrc != null:
return videoWithSrc(_that.id,_that.thumbnailSrc,_that.originalSrc,_that.duration);case ImageModelWithBytes() when imageWithBytes != null:
return imageWithBytes(_that.id,_that.thumbnailBytes);case VideoModelWithBytes() when videoWithBytes != null:
return videoWithBytes(_that.id,_that.thumbnailBytes,_that.duration);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id,  String thumbnailSrc,  String originalSrc)  imageWithSrc,required TResult Function( String id,  String thumbnailSrc,  String originalSrc,  Duration duration)  videoWithSrc,required TResult Function( String id,  Uint8List thumbnailBytes)  imageWithBytes,required TResult Function( String id,  Uint8List thumbnailBytes,  Duration duration)  videoWithBytes,}) {final _that = this;
switch (_that) {
case ImageModelWithSrc():
return imageWithSrc(_that.id,_that.thumbnailSrc,_that.originalSrc);case VideoModelWithSrc():
return videoWithSrc(_that.id,_that.thumbnailSrc,_that.originalSrc,_that.duration);case ImageModelWithBytes():
return imageWithBytes(_that.id,_that.thumbnailBytes);case VideoModelWithBytes():
return videoWithBytes(_that.id,_that.thumbnailBytes,_that.duration);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id,  String thumbnailSrc,  String originalSrc)?  imageWithSrc,TResult? Function( String id,  String thumbnailSrc,  String originalSrc,  Duration duration)?  videoWithSrc,TResult? Function( String id,  Uint8List thumbnailBytes)?  imageWithBytes,TResult? Function( String id,  Uint8List thumbnailBytes,  Duration duration)?  videoWithBytes,}) {final _that = this;
switch (_that) {
case ImageModelWithSrc() when imageWithSrc != null:
return imageWithSrc(_that.id,_that.thumbnailSrc,_that.originalSrc);case VideoModelWithSrc() when videoWithSrc != null:
return videoWithSrc(_that.id,_that.thumbnailSrc,_that.originalSrc,_that.duration);case ImageModelWithBytes() when imageWithBytes != null:
return imageWithBytes(_that.id,_that.thumbnailBytes);case VideoModelWithBytes() when videoWithBytes != null:
return videoWithBytes(_that.id,_that.thumbnailBytes,_that.duration);case _:
  return null;

}
}

}

/// @nodoc


class ImageModelWithSrc with DiagnosticableTreeMixin implements ThumbnailModel {
  const ImageModelWithSrc({required this.id, required this.thumbnailSrc, required this.originalSrc});
  

@override final  String id;
 final  String thumbnailSrc;
 final  String originalSrc;

/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageModelWithSrcCopyWith<ImageModelWithSrc> get copyWith => _$ImageModelWithSrcCopyWithImpl<ImageModelWithSrc>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ThumbnailModel.imageWithSrc'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('thumbnailSrc', thumbnailSrc))..add(DiagnosticsProperty('originalSrc', originalSrc));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageModelWithSrc&&(identical(other.id, id) || other.id == id)&&(identical(other.thumbnailSrc, thumbnailSrc) || other.thumbnailSrc == thumbnailSrc)&&(identical(other.originalSrc, originalSrc) || other.originalSrc == originalSrc));
}


@override
int get hashCode => Object.hash(runtimeType,id,thumbnailSrc,originalSrc);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ThumbnailModel.imageWithSrc(id: $id, thumbnailSrc: $thumbnailSrc, originalSrc: $originalSrc)';
}


}

/// @nodoc
abstract mixin class $ImageModelWithSrcCopyWith<$Res> implements $ThumbnailModelCopyWith<$Res> {
  factory $ImageModelWithSrcCopyWith(ImageModelWithSrc value, $Res Function(ImageModelWithSrc) _then) = _$ImageModelWithSrcCopyWithImpl;
@override @useResult
$Res call({
 String id, String thumbnailSrc, String originalSrc
});




}
/// @nodoc
class _$ImageModelWithSrcCopyWithImpl<$Res>
    implements $ImageModelWithSrcCopyWith<$Res> {
  _$ImageModelWithSrcCopyWithImpl(this._self, this._then);

  final ImageModelWithSrc _self;
  final $Res Function(ImageModelWithSrc) _then;

/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? thumbnailSrc = null,Object? originalSrc = null,}) {
  return _then(ImageModelWithSrc(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,thumbnailSrc: null == thumbnailSrc ? _self.thumbnailSrc : thumbnailSrc // ignore: cast_nullable_to_non_nullable
as String,originalSrc: null == originalSrc ? _self.originalSrc : originalSrc // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class VideoModelWithSrc with DiagnosticableTreeMixin implements ThumbnailModel {
  const VideoModelWithSrc({required this.id, required this.thumbnailSrc, required this.originalSrc, required this.duration});
  

@override final  String id;
 final  String thumbnailSrc;
 final  String originalSrc;
 final  Duration duration;

/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoModelWithSrcCopyWith<VideoModelWithSrc> get copyWith => _$VideoModelWithSrcCopyWithImpl<VideoModelWithSrc>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ThumbnailModel.videoWithSrc'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('thumbnailSrc', thumbnailSrc))..add(DiagnosticsProperty('originalSrc', originalSrc))..add(DiagnosticsProperty('duration', duration));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoModelWithSrc&&(identical(other.id, id) || other.id == id)&&(identical(other.thumbnailSrc, thumbnailSrc) || other.thumbnailSrc == thumbnailSrc)&&(identical(other.originalSrc, originalSrc) || other.originalSrc == originalSrc)&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,id,thumbnailSrc,originalSrc,duration);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ThumbnailModel.videoWithSrc(id: $id, thumbnailSrc: $thumbnailSrc, originalSrc: $originalSrc, duration: $duration)';
}


}

/// @nodoc
abstract mixin class $VideoModelWithSrcCopyWith<$Res> implements $ThumbnailModelCopyWith<$Res> {
  factory $VideoModelWithSrcCopyWith(VideoModelWithSrc value, $Res Function(VideoModelWithSrc) _then) = _$VideoModelWithSrcCopyWithImpl;
@override @useResult
$Res call({
 String id, String thumbnailSrc, String originalSrc, Duration duration
});




}
/// @nodoc
class _$VideoModelWithSrcCopyWithImpl<$Res>
    implements $VideoModelWithSrcCopyWith<$Res> {
  _$VideoModelWithSrcCopyWithImpl(this._self, this._then);

  final VideoModelWithSrc _self;
  final $Res Function(VideoModelWithSrc) _then;

/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? thumbnailSrc = null,Object? originalSrc = null,Object? duration = null,}) {
  return _then(VideoModelWithSrc(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,thumbnailSrc: null == thumbnailSrc ? _self.thumbnailSrc : thumbnailSrc // ignore: cast_nullable_to_non_nullable
as String,originalSrc: null == originalSrc ? _self.originalSrc : originalSrc // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc


class ImageModelWithBytes with DiagnosticableTreeMixin implements ThumbnailModel {
  const ImageModelWithBytes({required this.id, required this.thumbnailBytes});
  

@override final  String id;
 final  Uint8List thumbnailBytes;

/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageModelWithBytesCopyWith<ImageModelWithBytes> get copyWith => _$ImageModelWithBytesCopyWithImpl<ImageModelWithBytes>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ThumbnailModel.imageWithBytes'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('thumbnailBytes', thumbnailBytes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageModelWithBytes&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.thumbnailBytes, thumbnailBytes));
}


@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(thumbnailBytes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ThumbnailModel.imageWithBytes(id: $id, thumbnailBytes: $thumbnailBytes)';
}


}

/// @nodoc
abstract mixin class $ImageModelWithBytesCopyWith<$Res> implements $ThumbnailModelCopyWith<$Res> {
  factory $ImageModelWithBytesCopyWith(ImageModelWithBytes value, $Res Function(ImageModelWithBytes) _then) = _$ImageModelWithBytesCopyWithImpl;
@override @useResult
$Res call({
 String id, Uint8List thumbnailBytes
});




}
/// @nodoc
class _$ImageModelWithBytesCopyWithImpl<$Res>
    implements $ImageModelWithBytesCopyWith<$Res> {
  _$ImageModelWithBytesCopyWithImpl(this._self, this._then);

  final ImageModelWithBytes _self;
  final $Res Function(ImageModelWithBytes) _then;

/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? thumbnailBytes = null,}) {
  return _then(ImageModelWithBytes(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,thumbnailBytes: null == thumbnailBytes ? _self.thumbnailBytes : thumbnailBytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class VideoModelWithBytes with DiagnosticableTreeMixin implements ThumbnailModel {
  const VideoModelWithBytes({required this.id, required this.thumbnailBytes, required this.duration});
  

@override final  String id;
 final  Uint8List thumbnailBytes;
 final  Duration duration;

/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoModelWithBytesCopyWith<VideoModelWithBytes> get copyWith => _$VideoModelWithBytesCopyWithImpl<VideoModelWithBytes>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ThumbnailModel.videoWithBytes'))
    ..add(DiagnosticsProperty('id', id))..add(DiagnosticsProperty('thumbnailBytes', thumbnailBytes))..add(DiagnosticsProperty('duration', duration));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoModelWithBytes&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.thumbnailBytes, thumbnailBytes)&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(thumbnailBytes),duration);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ThumbnailModel.videoWithBytes(id: $id, thumbnailBytes: $thumbnailBytes, duration: $duration)';
}


}

/// @nodoc
abstract mixin class $VideoModelWithBytesCopyWith<$Res> implements $ThumbnailModelCopyWith<$Res> {
  factory $VideoModelWithBytesCopyWith(VideoModelWithBytes value, $Res Function(VideoModelWithBytes) _then) = _$VideoModelWithBytesCopyWithImpl;
@override @useResult
$Res call({
 String id, Uint8List thumbnailBytes, Duration duration
});




}
/// @nodoc
class _$VideoModelWithBytesCopyWithImpl<$Res>
    implements $VideoModelWithBytesCopyWith<$Res> {
  _$VideoModelWithBytesCopyWithImpl(this._self, this._then);

  final VideoModelWithBytes _self;
  final $Res Function(VideoModelWithBytes) _then;

/// Create a copy of ThumbnailModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? thumbnailBytes = null,Object? duration = null,}) {
  return _then(VideoModelWithBytes(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,thumbnailBytes: null == thumbnailBytes ? _self.thumbnailBytes : thumbnailBytes // ignore: cast_nullable_to_non_nullable
as Uint8List,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
