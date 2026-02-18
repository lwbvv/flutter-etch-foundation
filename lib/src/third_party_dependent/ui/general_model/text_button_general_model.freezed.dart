// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_button_general_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TextButtonGeneralModel<T> implements DiagnosticableTreeMixin {

 String get text;  Function(T) get onTap;
/// Create a copy of TextButtonGeneralModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextButtonGeneralModelCopyWith<T, TextButtonGeneralModel<T>> get copyWith => _$TextButtonGeneralModelCopyWithImpl<T, TextButtonGeneralModel<T>>(this as TextButtonGeneralModel<T>, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TextButtonGeneralModel<$T>'))
    ..add(DiagnosticsProperty('text', text))..add(DiagnosticsProperty('onTap', onTap));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextButtonGeneralModel<T>&&(identical(other.text, text) || other.text == text)&&(identical(other.onTap, onTap) || other.onTap == onTap));
}


@override
int get hashCode => Object.hash(runtimeType,text,onTap);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TextButtonGeneralModel<$T>(text: $text, onTap: $onTap)';
}


}

/// @nodoc
abstract mixin class $TextButtonGeneralModelCopyWith<T,$Res>  {
  factory $TextButtonGeneralModelCopyWith(TextButtonGeneralModel<T> value, $Res Function(TextButtonGeneralModel<T>) _then) = _$TextButtonGeneralModelCopyWithImpl;
@useResult
$Res call({
 String text,  Function(T) onTap
});




}
/// @nodoc
class _$TextButtonGeneralModelCopyWithImpl<T,$Res>
    implements $TextButtonGeneralModelCopyWith<T, $Res> {
  _$TextButtonGeneralModelCopyWithImpl(this._self, this._then);

  final TextButtonGeneralModel<T> _self;
  final $Res Function(TextButtonGeneralModel<T>) _then;

/// Create a copy of TextButtonGeneralModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? onTap = null,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,onTap: null == onTap ? _self.onTap : onTap // ignore: cast_nullable_to_non_nullable
as  Function(T),
  ));
}

}


/// Adds pattern-matching-related methods to [TextButtonGeneralModel].
extension TextButtonGeneralModelPatterns<T> on TextButtonGeneralModel<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TextButtonGeneralModel<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TextButtonGeneralModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TextButtonGeneralModel<T> value)  $default,){
final _that = this;
switch (_that) {
case _TextButtonGeneralModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TextButtonGeneralModel<T> value)?  $default,){
final _that = this;
switch (_that) {
case _TextButtonGeneralModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,   Function(T) onTap)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TextButtonGeneralModel() when $default != null:
return $default(_that.text,_that.onTap);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,   Function(T) onTap)  $default,) {final _that = this;
switch (_that) {
case _TextButtonGeneralModel():
return $default(_that.text,_that.onTap);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,   Function(T) onTap)?  $default,) {final _that = this;
switch (_that) {
case _TextButtonGeneralModel() when $default != null:
return $default(_that.text,_that.onTap);case _:
  return null;

}
}

}

/// @nodoc


class _TextButtonGeneralModel<T> with DiagnosticableTreeMixin implements TextButtonGeneralModel<T> {
  const _TextButtonGeneralModel({required this.text, required this.onTap});
  

@override final  String text;
@override final   Function(T) onTap;

/// Create a copy of TextButtonGeneralModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TextButtonGeneralModelCopyWith<T, _TextButtonGeneralModel<T>> get copyWith => __$TextButtonGeneralModelCopyWithImpl<T, _TextButtonGeneralModel<T>>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TextButtonGeneralModel<$T>'))
    ..add(DiagnosticsProperty('text', text))..add(DiagnosticsProperty('onTap', onTap));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextButtonGeneralModel<T>&&(identical(other.text, text) || other.text == text)&&(identical(other.onTap, onTap) || other.onTap == onTap));
}


@override
int get hashCode => Object.hash(runtimeType,text,onTap);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TextButtonGeneralModel<$T>(text: $text, onTap: $onTap)';
}


}

/// @nodoc
abstract mixin class _$TextButtonGeneralModelCopyWith<T,$Res> implements $TextButtonGeneralModelCopyWith<T, $Res> {
  factory _$TextButtonGeneralModelCopyWith(_TextButtonGeneralModel<T> value, $Res Function(_TextButtonGeneralModel<T>) _then) = __$TextButtonGeneralModelCopyWithImpl;
@override @useResult
$Res call({
 String text,  Function(T) onTap
});




}
/// @nodoc
class __$TextButtonGeneralModelCopyWithImpl<T,$Res>
    implements _$TextButtonGeneralModelCopyWith<T, $Res> {
  __$TextButtonGeneralModelCopyWithImpl(this._self, this._then);

  final _TextButtonGeneralModel<T> _self;
  final $Res Function(_TextButtonGeneralModel<T>) _then;

/// Create a copy of TextButtonGeneralModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? onTap = null,}) {
  return _then(_TextButtonGeneralModel<T>(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,onTap: null == onTap ? _self.onTap : onTap // ignore: cast_nullable_to_non_nullable
as  Function(T),
  ));
}


}

// dart format on
