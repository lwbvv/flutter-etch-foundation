// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'infinity_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InfinityListState<T> implements DiagnosticableTreeMixin {

 List<T> get items; int? get currentPageNumber; int? get nextPageNumber;
/// Create a copy of InfinityListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InfinityListStateCopyWith<T, InfinityListState<T>> get copyWith => _$InfinityListStateCopyWithImpl<T, InfinityListState<T>>(this as InfinityListState<T>, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'InfinityListState<$T>'))
    ..add(DiagnosticsProperty('items', items))..add(DiagnosticsProperty('currentPageNumber', currentPageNumber))..add(DiagnosticsProperty('nextPageNumber', nextPageNumber));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InfinityListState<T>&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.currentPageNumber, currentPageNumber) || other.currentPageNumber == currentPageNumber)&&(identical(other.nextPageNumber, nextPageNumber) || other.nextPageNumber == nextPageNumber));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),currentPageNumber,nextPageNumber);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'InfinityListState<$T>(items: $items, currentPageNumber: $currentPageNumber, nextPageNumber: $nextPageNumber)';
}


}

/// @nodoc
abstract mixin class $InfinityListStateCopyWith<T,$Res>  {
  factory $InfinityListStateCopyWith(InfinityListState<T> value, $Res Function(InfinityListState<T>) _then) = _$InfinityListStateCopyWithImpl;
@useResult
$Res call({
 List<T> items, int? currentPageNumber, int? nextPageNumber
});




}
/// @nodoc
class _$InfinityListStateCopyWithImpl<T,$Res>
    implements $InfinityListStateCopyWith<T, $Res> {
  _$InfinityListStateCopyWithImpl(this._self, this._then);

  final InfinityListState<T> _self;
  final $Res Function(InfinityListState<T>) _then;

/// Create a copy of InfinityListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? currentPageNumber = freezed,Object? nextPageNumber = freezed,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,currentPageNumber: freezed == currentPageNumber ? _self.currentPageNumber : currentPageNumber // ignore: cast_nullable_to_non_nullable
as int?,nextPageNumber: freezed == nextPageNumber ? _self.nextPageNumber : nextPageNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [InfinityListState].
extension InfinityListStatePatterns<T> on InfinityListState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InfinityListState<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InfinityListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InfinityListState<T> value)  $default,){
final _that = this;
switch (_that) {
case _InfinityListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InfinityListState<T> value)?  $default,){
final _that = this;
switch (_that) {
case _InfinityListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> items,  int? currentPageNumber,  int? nextPageNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InfinityListState() when $default != null:
return $default(_that.items,_that.currentPageNumber,_that.nextPageNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> items,  int? currentPageNumber,  int? nextPageNumber)  $default,) {final _that = this;
switch (_that) {
case _InfinityListState():
return $default(_that.items,_that.currentPageNumber,_that.nextPageNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> items,  int? currentPageNumber,  int? nextPageNumber)?  $default,) {final _that = this;
switch (_that) {
case _InfinityListState() when $default != null:
return $default(_that.items,_that.currentPageNumber,_that.nextPageNumber);case _:
  return null;

}
}

}

/// @nodoc


class _InfinityListState<T> extends InfinityListState<T> with DiagnosticableTreeMixin {
  const _InfinityListState({required final  List<T> items, this.currentPageNumber, this.nextPageNumber}): _items = items,super._();
  

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int? currentPageNumber;
@override final  int? nextPageNumber;

/// Create a copy of InfinityListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InfinityListStateCopyWith<T, _InfinityListState<T>> get copyWith => __$InfinityListStateCopyWithImpl<T, _InfinityListState<T>>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'InfinityListState<$T>'))
    ..add(DiagnosticsProperty('items', items))..add(DiagnosticsProperty('currentPageNumber', currentPageNumber))..add(DiagnosticsProperty('nextPageNumber', nextPageNumber));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InfinityListState<T>&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.currentPageNumber, currentPageNumber) || other.currentPageNumber == currentPageNumber)&&(identical(other.nextPageNumber, nextPageNumber) || other.nextPageNumber == nextPageNumber));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),currentPageNumber,nextPageNumber);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'InfinityListState<$T>(items: $items, currentPageNumber: $currentPageNumber, nextPageNumber: $nextPageNumber)';
}


}

/// @nodoc
abstract mixin class _$InfinityListStateCopyWith<T,$Res> implements $InfinityListStateCopyWith<T, $Res> {
  factory _$InfinityListStateCopyWith(_InfinityListState<T> value, $Res Function(_InfinityListState<T>) _then) = __$InfinityListStateCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, int? currentPageNumber, int? nextPageNumber
});




}
/// @nodoc
class __$InfinityListStateCopyWithImpl<T,$Res>
    implements _$InfinityListStateCopyWith<T, $Res> {
  __$InfinityListStateCopyWithImpl(this._self, this._then);

  final _InfinityListState<T> _self;
  final $Res Function(_InfinityListState<T>) _then;

/// Create a copy of InfinityListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? currentPageNumber = freezed,Object? nextPageNumber = freezed,}) {
  return _then(_InfinityListState<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,currentPageNumber: freezed == currentPageNumber ? _self.currentPageNumber : currentPageNumber // ignore: cast_nullable_to_non_nullable
as int?,nextPageNumber: freezed == nextPageNumber ? _self.nextPageNumber : nextPageNumber // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
