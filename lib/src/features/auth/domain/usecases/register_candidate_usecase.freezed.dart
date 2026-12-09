// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_candidate_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegisterCandidateParams {

 String get name; String get phone; String get password; String get passwordConfirmation; int get currentCountryId; String get birthDate; int get genderId; String? get email;
/// Create a copy of RegisterCandidateParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterCandidateParamsCopyWith<RegisterCandidateParams> get copyWith => _$RegisterCandidateParamsCopyWithImpl<RegisterCandidateParams>(this as RegisterCandidateParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RegisterCandidateParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterCandidateParams&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.passwordConfirmation, _this.passwordConfirmation) || other.passwordConfirmation == _this.passwordConfirmation)&&(identical(other.currentCountryId, _this.currentCountryId) || other.currentCountryId == _this.currentCountryId)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.genderId, _this.genderId) || other.genderId == _this.genderId)&&(identical(other.email, _this.email) || other.email == _this.email));
}


@override
int get hashCode {
  final _this = this as RegisterCandidateParams;
  return Object.hash(runtimeType,_this.name,_this.phone,_this.password,_this.passwordConfirmation,_this.currentCountryId,_this.birthDate,_this.genderId,_this.email);
}

@override
String toString() {
  final _this = this as RegisterCandidateParams;
  return 'RegisterCandidateParams(name: ${_this.name}, phone: ${_this.phone}, password: ${_this.password}, passwordConfirmation: ${_this.passwordConfirmation}, currentCountryId: ${_this.currentCountryId}, birthDate: ${_this.birthDate}, genderId: ${_this.genderId}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $RegisterCandidateParamsCopyWith<$Res>  {
  factory $RegisterCandidateParamsCopyWith(RegisterCandidateParams value, $Res Function(RegisterCandidateParams) _then) = _$RegisterCandidateParamsCopyWithImpl;
@useResult
$Res call({
 String name, String phone, String password, String passwordConfirmation, int currentCountryId, String birthDate, int genderId, String? email
});




}
/// @nodoc
class _$RegisterCandidateParamsCopyWithImpl<$Res>
    implements $RegisterCandidateParamsCopyWith<$Res> {
  _$RegisterCandidateParamsCopyWithImpl(this._self, this._then);

  final RegisterCandidateParams _self;
  final $Res Function(RegisterCandidateParams) _then;

/// Create a copy of RegisterCandidateParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? phone = null,Object? password = null,Object? passwordConfirmation = null,Object? currentCountryId = null,Object? birthDate = null,Object? genderId = null,Object? email = freezed,}) {
  return _then(RegisterCandidateParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirmation: null == passwordConfirmation ? _self.passwordConfirmation : passwordConfirmation // ignore: cast_nullable_to_non_nullable
as String,currentCountryId: null == currentCountryId ? _self.currentCountryId : currentCountryId // ignore: cast_nullable_to_non_nullable
as int,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,genderId: null == genderId ? _self.genderId : genderId // ignore: cast_nullable_to_non_nullable
as int,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterCandidateParams].
extension RegisterCandidateParamsPatterns on RegisterCandidateParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterCandidateParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterCandidateParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterCandidateParams value)  $default,){
final _that = this;
switch (_that) {
case _RegisterCandidateParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterCandidateParams value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterCandidateParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String phone,  String password,  String passwordConfirmation,  int currentCountryId,  String birthDate,  int genderId,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterCandidateParams() when $default != null:
return $default(_that.name,_that.phone,_that.password,_that.passwordConfirmation,_that.currentCountryId,_that.birthDate,_that.genderId,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String phone,  String password,  String passwordConfirmation,  int currentCountryId,  String birthDate,  int genderId,  String? email)  $default,) {final _that = this;
switch (_that) {
case _RegisterCandidateParams():
return $default(_that.name,_that.phone,_that.password,_that.passwordConfirmation,_that.currentCountryId,_that.birthDate,_that.genderId,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String phone,  String password,  String passwordConfirmation,  int currentCountryId,  String birthDate,  int genderId,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _RegisterCandidateParams() when $default != null:
return $default(_that.name,_that.phone,_that.password,_that.passwordConfirmation,_that.currentCountryId,_that.birthDate,_that.genderId,_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _RegisterCandidateParams implements RegisterCandidateParams {
  const _RegisterCandidateParams({required this.name, required this.phone, required this.password, required this.passwordConfirmation, required this.currentCountryId, required this.birthDate, required this.genderId, this.email});
  

@override final  String name;
@override final  String phone;
@override final  String password;
@override final  String passwordConfirmation;
@override final  int currentCountryId;
@override final  String birthDate;
@override final  int genderId;
@override final  String? email;

/// Create a copy of RegisterCandidateParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterCandidateParamsCopyWith<_RegisterCandidateParams> get copyWith => __$RegisterCandidateParamsCopyWithImpl<_RegisterCandidateParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterCandidateParams&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.password, password) || other.password == password)&&(identical(other.passwordConfirmation, passwordConfirmation) || other.passwordConfirmation == passwordConfirmation)&&(identical(other.currentCountryId, currentCountryId) || other.currentCountryId == currentCountryId)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.genderId, genderId) || other.genderId == genderId)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,phone,password,passwordConfirmation,currentCountryId,birthDate,genderId,email);
}

@override
String toString() {
    return 'RegisterCandidateParams(name: $name, phone: $phone, password: $password, passwordConfirmation: $passwordConfirmation, currentCountryId: $currentCountryId, birthDate: $birthDate, genderId: $genderId, email: $email)';
}


}

/// @nodoc
abstract mixin class _$RegisterCandidateParamsCopyWith<$Res> implements $RegisterCandidateParamsCopyWith<$Res> {
  factory _$RegisterCandidateParamsCopyWith(_RegisterCandidateParams value, $Res Function(_RegisterCandidateParams) _then) = __$RegisterCandidateParamsCopyWithImpl;
@override @useResult
$Res call({
 String name, String phone, String password, String passwordConfirmation, int currentCountryId, String birthDate, int genderId, String? email
});




}
/// @nodoc
class __$RegisterCandidateParamsCopyWithImpl<$Res>
    implements _$RegisterCandidateParamsCopyWith<$Res> {
  __$RegisterCandidateParamsCopyWithImpl(this._self, this._then);

  final _RegisterCandidateParams _self;
  final $Res Function(_RegisterCandidateParams) _then;

/// Create a copy of RegisterCandidateParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? phone = null,Object? password = null,Object? passwordConfirmation = null,Object? currentCountryId = null,Object? birthDate = null,Object? genderId = null,Object? email = freezed,}) {
  return _then(_RegisterCandidateParams(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirmation: null == passwordConfirmation ? _self.passwordConfirmation : passwordConfirmation // ignore: cast_nullable_to_non_nullable
as String,currentCountryId: null == currentCountryId ? _self.currentCountryId : currentCountryId // ignore: cast_nullable_to_non_nullable
as int,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,genderId: null == genderId ? _self.genderId : genderId // ignore: cast_nullable_to_non_nullable
as int,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
