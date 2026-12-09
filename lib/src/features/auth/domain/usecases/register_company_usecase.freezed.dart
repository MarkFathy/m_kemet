// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_company_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegisterCompanyParams {

 String get name; String get phone; String get password; String get passwordConfirmation; String? get email;
/// Create a copy of RegisterCompanyParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterCompanyParamsCopyWith<RegisterCompanyParams> get copyWith => _$RegisterCompanyParamsCopyWithImpl<RegisterCompanyParams>(this as RegisterCompanyParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RegisterCompanyParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterCompanyParams&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.passwordConfirmation, _this.passwordConfirmation) || other.passwordConfirmation == _this.passwordConfirmation)&&(identical(other.email, _this.email) || other.email == _this.email));
}


@override
int get hashCode {
  final _this = this as RegisterCompanyParams;
  return Object.hash(runtimeType,_this.name,_this.phone,_this.password,_this.passwordConfirmation,_this.email);
}

@override
String toString() {
  final _this = this as RegisterCompanyParams;
  return 'RegisterCompanyParams(name: ${_this.name}, phone: ${_this.phone}, password: ${_this.password}, passwordConfirmation: ${_this.passwordConfirmation}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $RegisterCompanyParamsCopyWith<$Res>  {
  factory $RegisterCompanyParamsCopyWith(RegisterCompanyParams value, $Res Function(RegisterCompanyParams) _then) = _$RegisterCompanyParamsCopyWithImpl;
@useResult
$Res call({
 String name, String phone, String password, String passwordConfirmation, String? email
});




}
/// @nodoc
class _$RegisterCompanyParamsCopyWithImpl<$Res>
    implements $RegisterCompanyParamsCopyWith<$Res> {
  _$RegisterCompanyParamsCopyWithImpl(this._self, this._then);

  final RegisterCompanyParams _self;
  final $Res Function(RegisterCompanyParams) _then;

/// Create a copy of RegisterCompanyParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? phone = null,Object? password = null,Object? passwordConfirmation = null,Object? email = freezed,}) {
  return _then(RegisterCompanyParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirmation: null == passwordConfirmation ? _self.passwordConfirmation : passwordConfirmation // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterCompanyParams].
extension RegisterCompanyParamsPatterns on RegisterCompanyParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterCompanyParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterCompanyParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterCompanyParams value)  $default,){
final _that = this;
switch (_that) {
case _RegisterCompanyParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterCompanyParams value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterCompanyParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String phone,  String password,  String passwordConfirmation,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterCompanyParams() when $default != null:
return $default(_that.name,_that.phone,_that.password,_that.passwordConfirmation,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String phone,  String password,  String passwordConfirmation,  String? email)  $default,) {final _that = this;
switch (_that) {
case _RegisterCompanyParams():
return $default(_that.name,_that.phone,_that.password,_that.passwordConfirmation,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String phone,  String password,  String passwordConfirmation,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _RegisterCompanyParams() when $default != null:
return $default(_that.name,_that.phone,_that.password,_that.passwordConfirmation,_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _RegisterCompanyParams implements RegisterCompanyParams {
  const _RegisterCompanyParams({required this.name, required this.phone, required this.password, required this.passwordConfirmation, this.email});
  

@override final  String name;
@override final  String phone;
@override final  String password;
@override final  String passwordConfirmation;
@override final  String? email;

/// Create a copy of RegisterCompanyParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterCompanyParamsCopyWith<_RegisterCompanyParams> get copyWith => __$RegisterCompanyParamsCopyWithImpl<_RegisterCompanyParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterCompanyParams&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.password, password) || other.password == password)&&(identical(other.passwordConfirmation, passwordConfirmation) || other.passwordConfirmation == passwordConfirmation)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,phone,password,passwordConfirmation,email);
}

@override
String toString() {
    return 'RegisterCompanyParams(name: $name, phone: $phone, password: $password, passwordConfirmation: $passwordConfirmation, email: $email)';
}


}

/// @nodoc
abstract mixin class _$RegisterCompanyParamsCopyWith<$Res> implements $RegisterCompanyParamsCopyWith<$Res> {
  factory _$RegisterCompanyParamsCopyWith(_RegisterCompanyParams value, $Res Function(_RegisterCompanyParams) _then) = __$RegisterCompanyParamsCopyWithImpl;
@override @useResult
$Res call({
 String name, String phone, String password, String passwordConfirmation, String? email
});




}
/// @nodoc
class __$RegisterCompanyParamsCopyWithImpl<$Res>
    implements _$RegisterCompanyParamsCopyWith<$Res> {
  __$RegisterCompanyParamsCopyWithImpl(this._self, this._then);

  final _RegisterCompanyParams _self;
  final $Res Function(_RegisterCompanyParams) _then;

/// Create a copy of RegisterCompanyParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? phone = null,Object? password = null,Object? passwordConfirmation = null,Object? email = freezed,}) {
  return _then(_RegisterCompanyParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirmation: null == passwordConfirmation ? _self.passwordConfirmation : passwordConfirmation // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
