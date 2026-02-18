// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageSource implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ImageSource'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageSource);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ImageSource()';
}


}

/// @nodoc
class $ImageSourceCopyWith<$Res>  {
$ImageSourceCopyWith(ImageSource _, $Res Function(ImageSource) __);
}


/// Adds pattern-matching-related methods to [ImageSource].
extension ImageSourcePatterns on ImageSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Network value)?  network,TResult Function( Local value)?  local,TResult Function( Bytes value)?  bytes,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Network() when network != null:
return network(_that);case Local() when local != null:
return local(_that);case Bytes() when bytes != null:
return bytes(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Network value)  network,required TResult Function( Local value)  local,required TResult Function( Bytes value)  bytes,}){
final _that = this;
switch (_that) {
case Network():
return network(_that);case Local():
return local(_that);case Bytes():
return bytes(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Network value)?  network,TResult? Function( Local value)?  local,TResult? Function( Bytes value)?  bytes,}){
final _that = this;
switch (_that) {
case Network() when network != null:
return network(_that);case Local() when local != null:
return local(_that);case Bytes() when bytes != null:
return bytes(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String url,  String? blurHash)?  network,TResult Function( String path)?  local,TResult Function( Uint8List bytes)?  bytes,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Network() when network != null:
return network(_that.url,_that.blurHash);case Local() when local != null:
return local(_that.path);case Bytes() when bytes != null:
return bytes(_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String url,  String? blurHash)  network,required TResult Function( String path)  local,required TResult Function( Uint8List bytes)  bytes,}) {final _that = this;
switch (_that) {
case Network():
return network(_that.url,_that.blurHash);case Local():
return local(_that.path);case Bytes():
return bytes(_that.bytes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String url,  String? blurHash)?  network,TResult? Function( String path)?  local,TResult? Function( Uint8List bytes)?  bytes,}) {final _that = this;
switch (_that) {
case Network() when network != null:
return network(_that.url,_that.blurHash);case Local() when local != null:
return local(_that.path);case Bytes() when bytes != null:
return bytes(_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class Network extends ImageSource with DiagnosticableTreeMixin {
  const Network(this.url, {this.blurHash}): super._();
  

 final  String url;
 final  String? blurHash;

/// Create a copy of ImageSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NetworkCopyWith<Network> get copyWith => _$NetworkCopyWithImpl<Network>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ImageSource.network'))
    ..add(DiagnosticsProperty('url', url))..add(DiagnosticsProperty('blurHash', blurHash));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Network&&(identical(other.url, url) || other.url == url)&&(identical(other.blurHash, blurHash) || other.blurHash == blurHash));
}


@override
int get hashCode => Object.hash(runtimeType,url,blurHash);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ImageSource.network(url: $url, blurHash: $blurHash)';
}


}

/// @nodoc
abstract mixin class $NetworkCopyWith<$Res> implements $ImageSourceCopyWith<$Res> {
  factory $NetworkCopyWith(Network value, $Res Function(Network) _then) = _$NetworkCopyWithImpl;
@useResult
$Res call({
 String url, String? blurHash
});




}
/// @nodoc
class _$NetworkCopyWithImpl<$Res>
    implements $NetworkCopyWith<$Res> {
  _$NetworkCopyWithImpl(this._self, this._then);

  final Network _self;
  final $Res Function(Network) _then;

/// Create a copy of ImageSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? url = null,Object? blurHash = freezed,}) {
  return _then(Network(
null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,blurHash: freezed == blurHash ? _self.blurHash : blurHash // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class Local extends ImageSource with DiagnosticableTreeMixin {
  const Local(this.path): super._();
  

 final  String path;

/// Create a copy of ImageSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalCopyWith<Local> get copyWith => _$LocalCopyWithImpl<Local>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ImageSource.local'))
    ..add(DiagnosticsProperty('path', path));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Local&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode => Object.hash(runtimeType,path);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ImageSource.local(path: $path)';
}


}

/// @nodoc
abstract mixin class $LocalCopyWith<$Res> implements $ImageSourceCopyWith<$Res> {
  factory $LocalCopyWith(Local value, $Res Function(Local) _then) = _$LocalCopyWithImpl;
@useResult
$Res call({
 String path
});




}
/// @nodoc
class _$LocalCopyWithImpl<$Res>
    implements $LocalCopyWith<$Res> {
  _$LocalCopyWithImpl(this._self, this._then);

  final Local _self;
  final $Res Function(Local) _then;

/// Create a copy of ImageSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? path = null,}) {
  return _then(Local(
null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Bytes extends ImageSource with DiagnosticableTreeMixin {
  const Bytes(this.bytes): super._();
  

 final  Uint8List bytes;

/// Create a copy of ImageSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BytesCopyWith<Bytes> get copyWith => _$BytesCopyWithImpl<Bytes>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ImageSource.bytes'))
    ..add(DiagnosticsProperty('bytes', bytes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bytes&&const DeepCollectionEquality().equals(other.bytes, bytes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(bytes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ImageSource.bytes(bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $BytesCopyWith<$Res> implements $ImageSourceCopyWith<$Res> {
  factory $BytesCopyWith(Bytes value, $Res Function(Bytes) _then) = _$BytesCopyWithImpl;
@useResult
$Res call({
 Uint8List bytes
});




}
/// @nodoc
class _$BytesCopyWithImpl<$Res>
    implements $BytesCopyWith<$Res> {
  _$BytesCopyWithImpl(this._self, this._then);

  final Bytes _self;
  final $Res Function(Bytes) _then;

/// Create a copy of ImageSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bytes = null,}) {
  return _then(Bytes(
null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

// dart format on
