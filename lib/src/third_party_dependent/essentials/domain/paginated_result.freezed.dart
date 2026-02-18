// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedResult<T> {

 T get data; int get currentPage; int? get nextPage;
/// Create a copy of PaginatedResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedResultCopyWith<T, PaginatedResult<T>> get copyWith => _$PaginatedResultCopyWithImpl<T, PaginatedResult<T>>(this as PaginatedResult<T>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedResult<T>&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),currentPage,nextPage);

@override
String toString() {
  return 'PaginatedResult<$T>(data: $data, currentPage: $currentPage, nextPage: $nextPage)';
}


}

/// @nodoc
abstract mixin class $PaginatedResultCopyWith<T,$Res>  {
  factory $PaginatedResultCopyWith(PaginatedResult<T> value, $Res Function(PaginatedResult<T>) _then) = _$PaginatedResultCopyWithImpl;
@useResult
$Res call({
 T data, int currentPage, int? nextPage
});




}
/// @nodoc
class _$PaginatedResultCopyWithImpl<T,$Res>
    implements $PaginatedResultCopyWith<T, $Res> {
  _$PaginatedResultCopyWithImpl(this._self, this._then);

  final PaginatedResult<T> _self;
  final $Res Function(PaginatedResult<T>) _then;

/// Create a copy of PaginatedResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = freezed,Object? currentPage = null,Object? nextPage = freezed,}) {
  return _then(_self.copyWith(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,nextPage: freezed == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedResult].
extension PaginatedResultPatterns<T> on PaginatedResult<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedResult<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedResult<T> value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedResult<T> value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( T data,  int currentPage,  int? nextPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedResult() when $default != null:
return $default(_that.data,_that.currentPage,_that.nextPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( T data,  int currentPage,  int? nextPage)  $default,) {final _that = this;
switch (_that) {
case _PaginatedResult():
return $default(_that.data,_that.currentPage,_that.nextPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( T data,  int currentPage,  int? nextPage)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedResult() when $default != null:
return $default(_that.data,_that.currentPage,_that.nextPage);case _:
  return null;

}
}

}

/// @nodoc


class _PaginatedResult<T> implements PaginatedResult<T> {
  const _PaginatedResult({required this.data, required this.currentPage, required this.nextPage});
  

@override final  T data;
@override final  int currentPage;
@override final  int? nextPage;

/// Create a copy of PaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedResultCopyWith<T, _PaginatedResult<T>> get copyWith => __$PaginatedResultCopyWithImpl<T, _PaginatedResult<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedResult<T>&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),currentPage,nextPage);

@override
String toString() {
  return 'PaginatedResult<$T>(data: $data, currentPage: $currentPage, nextPage: $nextPage)';
}


}

/// @nodoc
abstract mixin class _$PaginatedResultCopyWith<T,$Res> implements $PaginatedResultCopyWith<T, $Res> {
  factory _$PaginatedResultCopyWith(_PaginatedResult<T> value, $Res Function(_PaginatedResult<T>) _then) = __$PaginatedResultCopyWithImpl;
@override @useResult
$Res call({
 T data, int currentPage, int? nextPage
});




}
/// @nodoc
class __$PaginatedResultCopyWithImpl<T,$Res>
    implements _$PaginatedResultCopyWith<T, $Res> {
  __$PaginatedResultCopyWithImpl(this._self, this._then);

  final _PaginatedResult<T> _self;
  final $Res Function(_PaginatedResult<T>) _then;

/// Create a copy of PaginatedResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = freezed,Object? currentPage = null,Object? nextPage = freezed,}) {
  return _then(_PaginatedResult<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,nextPage: freezed == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$PagingInformation {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PagingInformation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PagingInformation()';
}


}

/// @nodoc
class $PagingInformationCopyWith<$Res>  {
$PagingInformationCopyWith(PagingInformation _, $Res Function(PagingInformation) __);
}


/// Adds pattern-matching-related methods to [PagingInformation].
extension PagingInformationPatterns on PagingInformation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PagingInformationNumber value)?  info,TResult Function( PagingInformationUnload value)?  unLoad,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PagingInformationNumber() when info != null:
return info(_that);case PagingInformationUnload() when unLoad != null:
return unLoad(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PagingInformationNumber value)  info,required TResult Function( PagingInformationUnload value)  unLoad,}){
final _that = this;
switch (_that) {
case PagingInformationNumber():
return info(_that);case PagingInformationUnload():
return unLoad(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PagingInformationNumber value)?  info,TResult? Function( PagingInformationUnload value)?  unLoad,}){
final _that = this;
switch (_that) {
case PagingInformationNumber() when info != null:
return info(_that);case PagingInformationUnload() when unLoad != null:
return unLoad(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int currentPage,  int? nextPage)?  info,TResult Function()?  unLoad,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PagingInformationNumber() when info != null:
return info(_that.currentPage,_that.nextPage);case PagingInformationUnload() when unLoad != null:
return unLoad();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int currentPage,  int? nextPage)  info,required TResult Function()  unLoad,}) {final _that = this;
switch (_that) {
case PagingInformationNumber():
return info(_that.currentPage,_that.nextPage);case PagingInformationUnload():
return unLoad();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int currentPage,  int? nextPage)?  info,TResult? Function()?  unLoad,}) {final _that = this;
switch (_that) {
case PagingInformationNumber() when info != null:
return info(_that.currentPage,_that.nextPage);case PagingInformationUnload() when unLoad != null:
return unLoad();case _:
  return null;

}
}

}

/// @nodoc


class PagingInformationNumber extends PagingInformation {
  const PagingInformationNumber({required this.currentPage, required this.nextPage}): super._();
  

 final  int currentPage;
 final  int? nextPage;

/// Create a copy of PagingInformation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PagingInformationNumberCopyWith<PagingInformationNumber> get copyWith => _$PagingInformationNumberCopyWithImpl<PagingInformationNumber>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PagingInformationNumber&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.nextPage, nextPage) || other.nextPage == nextPage));
}


@override
int get hashCode => Object.hash(runtimeType,currentPage,nextPage);

@override
String toString() {
  return 'PagingInformation.info(currentPage: $currentPage, nextPage: $nextPage)';
}


}

/// @nodoc
abstract mixin class $PagingInformationNumberCopyWith<$Res> implements $PagingInformationCopyWith<$Res> {
  factory $PagingInformationNumberCopyWith(PagingInformationNumber value, $Res Function(PagingInformationNumber) _then) = _$PagingInformationNumberCopyWithImpl;
@useResult
$Res call({
 int currentPage, int? nextPage
});




}
/// @nodoc
class _$PagingInformationNumberCopyWithImpl<$Res>
    implements $PagingInformationNumberCopyWith<$Res> {
  _$PagingInformationNumberCopyWithImpl(this._self, this._then);

  final PagingInformationNumber _self;
  final $Res Function(PagingInformationNumber) _then;

/// Create a copy of PagingInformation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currentPage = null,Object? nextPage = freezed,}) {
  return _then(PagingInformationNumber(
currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,nextPage: freezed == nextPage ? _self.nextPage : nextPage // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class PagingInformationUnload extends PagingInformation {
  const PagingInformationUnload(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PagingInformationUnload);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PagingInformation.unLoad()';
}


}




// dart format on
