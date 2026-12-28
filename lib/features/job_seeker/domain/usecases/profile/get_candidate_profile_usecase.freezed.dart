// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_candidate_profile_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetCandidateProfileParams {

 RequestCancellation? get cancellation;
/// Create a copy of GetCandidateProfileParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetCandidateProfileParamsCopyWith<GetCandidateProfileParams> get copyWith => _$GetCandidateProfileParamsCopyWithImpl<GetCandidateProfileParams>(this as GetCandidateProfileParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GetCandidateProfileParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetCandidateProfileParams&&(identical(other.cancellation, _this.cancellation) || other.cancellation == _this.cancellation));
}


@override
int get hashCode {
  final _this = this as GetCandidateProfileParams;
  return Object.hash(runtimeType,_this.cancellation);
}

@override
String toString() {
  final _this = this as GetCandidateProfileParams;
  return 'GetCandidateProfileParams(cancellation: ${_this.cancellation})';
}


}

/// @nodoc
abstract mixin class $GetCandidateProfileParamsCopyWith<$Res>  {
  factory $GetCandidateProfileParamsCopyWith(GetCandidateProfileParams value, $Res Function(GetCandidateProfileParams) _then) = _$GetCandidateProfileParamsCopyWithImpl;
@useResult
$Res call({
 RequestCancellation? cancellation
});




}
/// @nodoc
class _$GetCandidateProfileParamsCopyWithImpl<$Res>
    implements $GetCandidateProfileParamsCopyWith<$Res> {
  _$GetCandidateProfileParamsCopyWithImpl(this._self, this._then);

  final GetCandidateProfileParams _self;
  final $Res Function(GetCandidateProfileParams) _then;

/// Create a copy of GetCandidateProfileParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cancellation = freezed,}) {
  return _then(GetCandidateProfileParams(
cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetCandidateProfileParams].
extension GetCandidateProfileParamsPatterns on GetCandidateProfileParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetCandidateProfileParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetCandidateProfileParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetCandidateProfileParams value)  $default,){
final _that = this;
switch (_that) {
case _GetCandidateProfileParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetCandidateProfileParams value)?  $default,){
final _that = this;
switch (_that) {
case _GetCandidateProfileParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RequestCancellation? cancellation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetCandidateProfileParams() when $default != null:
return $default(_that.cancellation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RequestCancellation? cancellation)  $default,) {final _that = this;
switch (_that) {
case _GetCandidateProfileParams():
return $default(_that.cancellation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RequestCancellation? cancellation)?  $default,) {final _that = this;
switch (_that) {
case _GetCandidateProfileParams() when $default != null:
return $default(_that.cancellation);case _:
  return null;

}
}

}

/// @nodoc


class _GetCandidateProfileParams implements GetCandidateProfileParams {
  const _GetCandidateProfileParams({this.cancellation});
  

@override final  RequestCancellation? cancellation;

/// Create a copy of GetCandidateProfileParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetCandidateProfileParamsCopyWith<_GetCandidateProfileParams> get copyWith => __$GetCandidateProfileParamsCopyWithImpl<_GetCandidateProfileParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetCandidateProfileParams&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cancellation);
}

@override
String toString() {
    return 'GetCandidateProfileParams(cancellation: $cancellation)';
}


}

/// @nodoc
abstract mixin class _$GetCandidateProfileParamsCopyWith<$Res> implements $GetCandidateProfileParamsCopyWith<$Res> {
  factory _$GetCandidateProfileParamsCopyWith(_GetCandidateProfileParams value, $Res Function(_GetCandidateProfileParams) _then) = __$GetCandidateProfileParamsCopyWithImpl;
@override @useResult
$Res call({
 RequestCancellation? cancellation
});




}
/// @nodoc
class __$GetCandidateProfileParamsCopyWithImpl<$Res>
    implements _$GetCandidateProfileParamsCopyWith<$Res> {
  __$GetCandidateProfileParamsCopyWithImpl(this._self, this._then);

  final _GetCandidateProfileParams _self;
  final $Res Function(_GetCandidateProfileParams) _then;

/// Create a copy of GetCandidateProfileParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cancellation = freezed,}) {
  return _then(_GetCandidateProfileParams(
cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}


}

// dart format on
