// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_company_detail_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GetCompanyDetailParams {

 int get companyId; RequestCancellation? get cancellation;
/// Create a copy of GetCompanyDetailParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetCompanyDetailParamsCopyWith<GetCompanyDetailParams> get copyWith => _$GetCompanyDetailParamsCopyWithImpl<GetCompanyDetailParams>(this as GetCompanyDetailParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GetCompanyDetailParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetCompanyDetailParams&&(identical(other.companyId, _this.companyId) || other.companyId == _this.companyId)&&(identical(other.cancellation, _this.cancellation) || other.cancellation == _this.cancellation));
}


@override
int get hashCode {
  final _this = this as GetCompanyDetailParams;
  return Object.hash(runtimeType,_this.companyId,_this.cancellation);
}

@override
String toString() {
  final _this = this as GetCompanyDetailParams;
  return 'GetCompanyDetailParams(companyId: ${_this.companyId}, cancellation: ${_this.cancellation})';
}


}

/// @nodoc
abstract mixin class $GetCompanyDetailParamsCopyWith<$Res>  {
  factory $GetCompanyDetailParamsCopyWith(GetCompanyDetailParams value, $Res Function(GetCompanyDetailParams) _then) = _$GetCompanyDetailParamsCopyWithImpl;
@useResult
$Res call({
 int companyId, RequestCancellation? cancellation
});




}
/// @nodoc
class _$GetCompanyDetailParamsCopyWithImpl<$Res>
    implements $GetCompanyDetailParamsCopyWith<$Res> {
  _$GetCompanyDetailParamsCopyWithImpl(this._self, this._then);

  final GetCompanyDetailParams _self;
  final $Res Function(GetCompanyDetailParams) _then;

/// Create a copy of GetCompanyDetailParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? companyId = null,Object? cancellation = freezed,}) {
  return _then(GetCompanyDetailParams(
companyId: null == companyId ? _self.companyId : companyId // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetCompanyDetailParams].
extension GetCompanyDetailParamsPatterns on GetCompanyDetailParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetCompanyDetailParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetCompanyDetailParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetCompanyDetailParams value)  $default,){
final _that = this;
switch (_that) {
case _GetCompanyDetailParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetCompanyDetailParams value)?  $default,){
final _that = this;
switch (_that) {
case _GetCompanyDetailParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int companyId,  RequestCancellation? cancellation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetCompanyDetailParams() when $default != null:
return $default(_that.companyId,_that.cancellation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int companyId,  RequestCancellation? cancellation)  $default,) {final _that = this;
switch (_that) {
case _GetCompanyDetailParams():
return $default(_that.companyId,_that.cancellation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int companyId,  RequestCancellation? cancellation)?  $default,) {final _that = this;
switch (_that) {
case _GetCompanyDetailParams() when $default != null:
return $default(_that.companyId,_that.cancellation);case _:
  return null;

}
}

}

/// @nodoc


class _GetCompanyDetailParams implements GetCompanyDetailParams {
  const _GetCompanyDetailParams({required this.companyId, this.cancellation});
  

@override final  int companyId;
@override final  RequestCancellation? cancellation;

/// Create a copy of GetCompanyDetailParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetCompanyDetailParamsCopyWith<_GetCompanyDetailParams> get copyWith => __$GetCompanyDetailParamsCopyWithImpl<_GetCompanyDetailParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetCompanyDetailParams&&(identical(other.companyId, companyId) || other.companyId == companyId)&&(identical(other.cancellation, cancellation) || other.cancellation == cancellation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,companyId,cancellation);
}

@override
String toString() {
    return 'GetCompanyDetailParams(companyId: $companyId, cancellation: $cancellation)';
}


}

/// @nodoc
abstract mixin class _$GetCompanyDetailParamsCopyWith<$Res> implements $GetCompanyDetailParamsCopyWith<$Res> {
  factory _$GetCompanyDetailParamsCopyWith(_GetCompanyDetailParams value, $Res Function(_GetCompanyDetailParams) _then) = __$GetCompanyDetailParamsCopyWithImpl;
@override @useResult
$Res call({
 int companyId, RequestCancellation? cancellation
});




}
/// @nodoc
class __$GetCompanyDetailParamsCopyWithImpl<$Res>
    implements _$GetCompanyDetailParamsCopyWith<$Res> {
  __$GetCompanyDetailParamsCopyWithImpl(this._self, this._then);

  final _GetCompanyDetailParams _self;
  final $Res Function(_GetCompanyDetailParams) _then;

/// Create a copy of GetCompanyDetailParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? companyId = null,Object? cancellation = freezed,}) {
  return _then(_GetCompanyDetailParams(
companyId: null == companyId ? _self.companyId : companyId // ignore: cast_nullable_to_non_nullable
as int,cancellation: freezed == cancellation ? _self.cancellation : cancellation // ignore: cast_nullable_to_non_nullable
as RequestCancellation?,
  ));
}


}

// dart format on
