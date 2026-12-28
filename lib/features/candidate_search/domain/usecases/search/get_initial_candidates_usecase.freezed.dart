// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_initial_candidates_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetInitialCandidatesParams {

 int get page; RequestCancellation? get cancellation;
/// Create a copy of GetInitialCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetInitialCandidatesParamsCopyWith<GetInitialCandidatesParams> get copyWith => _$GetInitialCandidatesParamsCopyWithImpl<GetInitialCandidatesParams>(this as GetInitialCandidatesParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GetInitialCandidatesParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetInitialCandidatesParams&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.cancellation, _this.cancellation) || other.cancellation == _this.cancellation));
}


@override
int get hashCode {
  final _this = this as GetInitialCandidatesParams;
  return Object.hash(runtimeType,_this.page,_this.cancellation);
}

@override
String toString() {
  final _this = this as GetInitialCandidatesParams;
  return 'GetInitialCandidatesParams(page: ${_this.page}, cancellation: ${_this.cancellation})';
}


}

/// @nodoc
abstract mixin class $GetInitialCandidatesParamsCopyWith<$Res>  {
  factory $GetInitialCandidatesParamsCopyWith(GetInitialCandidatesParams value, $Res Function(GetInitialCandidatesParams) _then) = _$GetInitialCandidatesParamsCopyWithImpl;
@useResult
$Res call({
 int page, RequestCancellation? cancellation
});




}
/// @nodoc
class _$GetInitialCandidatesParamsCopyWithImpl<$Res>
    implements $GetInitialCandidatesParamsCopyWith<$Res> {
  _$GetInitialCandidatesParamsCopyWithImpl(this._self, this._then);

  final GetInitialCandidatesParams _self;
  final $Res Function(GetInitialCandidatesParams) _then;

/// Create a copy of GetInitialCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? cancellation = freezed,}) {
  return _then(GetInitialCandidatesParams(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetInitialCandidatesParams].
extension GetInitialCandidatesParamsPatterns on GetInitialCandidatesParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetInitialCandidatesParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetInitialCandidatesParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetInitialCandidatesParams value)  $default,){
final _that = this;
switch (_that) {
case _GetInitialCandidatesParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetInitialCandidatesParams value)?  $default,){
final _that = this;
switch (_that) {
case _GetInitialCandidatesParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int page,  RequestCancellation? cancellation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetInitialCandidatesParams() when $default != null:
return $default(_that.page,_that.cancellation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int page,  RequestCancellation? cancellation)  $default,) {final _that = this;
switch (_that) {
case _GetInitialCandidatesParams():
return $default(_that.page,_that.cancellation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int page,  RequestCancellation? cancellation)?  $default,) {final _that = this;
switch (_that) {
case _GetInitialCandidatesParams() when $default != null:
return $default(_that.page,_that.cancellation);case _:
  return null;

}
}

}

/// @nodoc


class _GetInitialCandidatesParams implements GetInitialCandidatesParams {
  const _GetInitialCandidatesParams({this.page = 1, this.cancellation});
  

@override@JsonKey() final  int page;
@override final  RequestCancellation? cancellation;

/// Create a copy of GetInitialCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetInitialCandidatesParamsCopyWith<_GetInitialCandidatesParams> get copyWith => __$GetInitialCandidatesParamsCopyWithImpl<_GetInitialCandidatesParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetInitialCandidatesParams&&(identical(other.page, page) || other.page == page)&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page,cancellation);
}

@override
String toString() {
    return 'GetInitialCandidatesParams(page: $page, cancellation: $cancellation)';
}


}

/// @nodoc
abstract mixin class _$GetInitialCandidatesParamsCopyWith<$Res> implements $GetInitialCandidatesParamsCopyWith<$Res> {
  factory _$GetInitialCandidatesParamsCopyWith(_GetInitialCandidatesParams value, $Res Function(_GetInitialCandidatesParams) _then) = __$GetInitialCandidatesParamsCopyWithImpl;
@override @useResult
$Res call({
 int page, RequestCancellation? cancellation
});




}
/// @nodoc
class __$GetInitialCandidatesParamsCopyWithImpl<$Res>
    implements _$GetInitialCandidatesParamsCopyWith<$Res> {
  __$GetInitialCandidatesParamsCopyWithImpl(this._self, this._then);

  final _GetInitialCandidatesParams _self;
  final $Res Function(_GetInitialCandidatesParams) _then;

/// Create a copy of GetInitialCandidatesParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? cancellation = freezed,}) {
  return _then(_GetInitialCandidatesParams(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}


}

// dart format on
