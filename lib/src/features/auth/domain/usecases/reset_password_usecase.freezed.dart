// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reset_password_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResetPasswordParams {

 String get email; String get code; String get password; String get passwordConfirmation;
/// Create a copy of ResetPasswordParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetPasswordParamsCopyWith<ResetPasswordParams> get copyWith => _$ResetPasswordParamsCopyWithImpl<ResetPasswordParams>(this as ResetPasswordParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResetPasswordParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetPasswordParams&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.passwordConfirmation, _this.passwordConfirmation) || other.passwordConfirmation == _this.passwordConfirmation));
}


@override
int get hashCode {
  final _this = this as ResetPasswordParams;
  return Object.hash(runtimeType,_this.email,_this.code,_this.password,_this.passwordConfirmation);
}

@override
String toString() {
  final _this = this as ResetPasswordParams;
  return 'ResetPasswordParams(email: ${_this.email}, code: ${_this.code}, password: ${_this.password}, passwordConfirmation: ${_this.passwordConfirmation})';
}


}

/// @nodoc
abstract mixin class $ResetPasswordParamsCopyWith<$Res>  {
  factory $ResetPasswordParamsCopyWith(ResetPasswordParams value, $Res Function(ResetPasswordParams) _then) = _$ResetPasswordParamsCopyWithImpl;
@useResult
$Res call({
 String email, String code, String password, String passwordConfirmation
});




}
/// @nodoc
class _$ResetPasswordParamsCopyWithImpl<$Res>
    implements $ResetPasswordParamsCopyWith<$Res> {
  _$ResetPasswordParamsCopyWithImpl(this._self, this._then);

  final ResetPasswordParams _self;
  final $Res Function(ResetPasswordParams) _then;

/// Create a copy of ResetPasswordParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? code = null,Object? password = null,Object? passwordConfirmation = null,}) {
  return _then(ResetPasswordParams(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirmation: null == passwordConfirmation ? _self.passwordConfirmation : passwordConfirmation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetPasswordParams].
extension ResetPasswordParamsPatterns on ResetPasswordParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetPasswordParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetPasswordParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetPasswordParams value)  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetPasswordParams value)?  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String code,  String password,  String passwordConfirmation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetPasswordParams() when $default != null:
return $default(_that.email,_that.code,_that.password,_that.passwordConfirmation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String code,  String password,  String passwordConfirmation)  $default,) {final _that = this;
switch (_that) {
case _ResetPasswordParams():
return $default(_that.email,_that.code,_that.password,_that.passwordConfirmation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String code,  String password,  String passwordConfirmation)?  $default,) {final _that = this;
switch (_that) {
case _ResetPasswordParams() when $default != null:
return $default(_that.email,_that.code,_that.password,_that.passwordConfirmation);case _:
  return null;

}
}

}

/// @nodoc


class _ResetPasswordParams implements ResetPasswordParams {
  const _ResetPasswordParams({required this.email, required this.code, required this.password, required this.passwordConfirmation});
  

@override final  String email;
@override final  String code;
@override final  String password;
@override final  String passwordConfirmation;

/// Create a copy of ResetPasswordParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetPasswordParamsCopyWith<_ResetPasswordParams> get copyWith => __$ResetPasswordParamsCopyWithImpl<_ResetPasswordParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetPasswordParams&&(identical(other.email, email) || other.email == email)&&(identical(other.code, code) || other.code == code)&&(identical(other.password, password) || other.password == password)&&(identical(other.passwordConfirmation, passwordConfirmation) || other.passwordConfirmation == passwordConfirmation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,code,password,passwordConfirmation);
}

@override
String toString() {
    return 'ResetPasswordParams(email: $email, code: $code, password: $password, passwordConfirmation: $passwordConfirmation)';
}


}

/// @nodoc
abstract mixin class _$ResetPasswordParamsCopyWith<$Res> implements $ResetPasswordParamsCopyWith<$Res> {
  factory _$ResetPasswordParamsCopyWith(_ResetPasswordParams value, $Res Function(_ResetPasswordParams) _then) = __$ResetPasswordParamsCopyWithImpl;
@override @useResult
$Res call({
 String email, String code, String password, String passwordConfirmation
});




}
/// @nodoc
class __$ResetPasswordParamsCopyWithImpl<$Res>
    implements _$ResetPasswordParamsCopyWith<$Res> {
  __$ResetPasswordParamsCopyWithImpl(this._self, this._then);

  final _ResetPasswordParams _self;
  final $Res Function(_ResetPasswordParams) _then;

/// Create a copy of ResetPasswordParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? code = null,Object? password = null,Object? passwordConfirmation = null,}) {
  return _then(_ResetPasswordParams(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirmation: null == passwordConfirmation ? _self.passwordConfirmation : passwordConfirmation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
