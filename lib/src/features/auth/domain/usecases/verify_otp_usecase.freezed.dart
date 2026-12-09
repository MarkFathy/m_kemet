// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verify_otp_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VerifyOtpParams {

 String get email; String get code; UserType? get expectedUserType;
/// Create a copy of VerifyOtpParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifyOtpParamsCopyWith<VerifyOtpParams> get copyWith => _$VerifyOtpParamsCopyWithImpl<VerifyOtpParams>(this as VerifyOtpParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VerifyOtpParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifyOtpParams&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.expectedUserType, _this.expectedUserType) || other.expectedUserType == _this.expectedUserType));
}


@override
int get hashCode {
  final _this = this as VerifyOtpParams;
  return Object.hash(runtimeType,_this.email,_this.code,_this.expectedUserType);
}

@override
String toString() {
  final _this = this as VerifyOtpParams;
  return 'VerifyOtpParams(email: ${_this.email}, code: ${_this.code}, expectedUserType: ${_this.expectedUserType})';
}


}

/// @nodoc
abstract mixin class $VerifyOtpParamsCopyWith<$Res>  {
  factory $VerifyOtpParamsCopyWith(VerifyOtpParams value, $Res Function(VerifyOtpParams) _then) = _$VerifyOtpParamsCopyWithImpl;
@useResult
$Res call({
 String email, String code, UserType? expectedUserType
});




}
/// @nodoc
class _$VerifyOtpParamsCopyWithImpl<$Res>
    implements $VerifyOtpParamsCopyWith<$Res> {
  _$VerifyOtpParamsCopyWithImpl(this._self, this._then);

  final VerifyOtpParams _self;
  final $Res Function(VerifyOtpParams) _then;

/// Create a copy of VerifyOtpParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? code = null,Object? expectedUserType = freezed,}) {
  return _then(VerifyOtpParams(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,expectedUserType: freezed == expectedUserType ? _self.expectedUserType : expectedUserType // ignore: cast_nullable_to_non_nullable
as UserType?,
  ));
}

}


/// Adds pattern-matching-related methods to [VerifyOtpParams].
extension VerifyOtpParamsPatterns on VerifyOtpParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifyOtpParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifyOtpParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifyOtpParams value)  $default,){
final _that = this;
switch (_that) {
case _VerifyOtpParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifyOtpParams value)?  $default,){
final _that = this;
switch (_that) {
case _VerifyOtpParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String code,  UserType? expectedUserType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifyOtpParams() when $default != null:
return $default(_that.email,_that.code,_that.expectedUserType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String code,  UserType? expectedUserType)  $default,) {final _that = this;
switch (_that) {
case _VerifyOtpParams():
return $default(_that.email,_that.code,_that.expectedUserType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String code,  UserType? expectedUserType)?  $default,) {final _that = this;
switch (_that) {
case _VerifyOtpParams() when $default != null:
return $default(_that.email,_that.code,_that.expectedUserType);case _:
  return null;

}
}

}

/// @nodoc


class _VerifyOtpParams implements VerifyOtpParams {
  const _VerifyOtpParams({required this.email, required this.code, this.expectedUserType});
  

@override final  String email;
@override final  String code;
@override final  UserType? expectedUserType;

/// Create a copy of VerifyOtpParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyOtpParamsCopyWith<_VerifyOtpParams> get copyWith => __$VerifyOtpParamsCopyWithImpl<_VerifyOtpParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyOtpParams&&(identical(other.email, email) || other.email == email)&&(identical(other.code, code) || other.code == code)&&(identical(other.expectedUserType, expectedUserType) || other.expectedUserType == expectedUserType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,code,expectedUserType);
}

@override
String toString() {
    return 'VerifyOtpParams(email: $email, code: $code, expectedUserType: $expectedUserType)';
}


}

/// @nodoc
abstract mixin class _$VerifyOtpParamsCopyWith<$Res> implements $VerifyOtpParamsCopyWith<$Res> {
  factory _$VerifyOtpParamsCopyWith(_VerifyOtpParams value, $Res Function(_VerifyOtpParams) _then) = __$VerifyOtpParamsCopyWithImpl;
@override @useResult
$Res call({
 String email, String code, UserType? expectedUserType
});




}
/// @nodoc
class __$VerifyOtpParamsCopyWithImpl<$Res>
    implements _$VerifyOtpParamsCopyWith<$Res> {
  __$VerifyOtpParamsCopyWithImpl(this._self, this._then);

  final _VerifyOtpParams _self;
  final $Res Function(_VerifyOtpParams) _then;

/// Create a copy of VerifyOtpParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? code = null,Object? expectedUserType = freezed,}) {
  return _then(_VerifyOtpParams(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,expectedUserType: freezed == expectedUserType ? _self.expectedUserType : expectedUserType // ignore: cast_nullable_to_non_nullable
as UserType?,
  ));
}


}

// dart format on
