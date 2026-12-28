// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AuthUserTypeSet value)?  userTypeSet,TResult Function( AuthPendingEmailSet value)?  pendingEmailSet,TResult Function( RegisterCandidateRequested value)?  registerCandidateRequested,TResult Function( RegisterCompanyRequested value)?  registerCompanyRequested,TResult Function( LoginRequested value)?  loginRequested,TResult Function( OtpVerifyRequested value)?  otpVerifyRequested,TResult Function( OtpResendRequested value)?  otpResendRequested,TResult Function( ResetOtpResendRequested value)?  resetOtpResendRequested,TResult Function( ForgotPasswordRequested value)?  forgotPasswordRequested,TResult Function( ResetOtpVerifyRequested value)?  resetOtpVerifyRequested,TResult Function( PasswordResetRequested value)?  passwordResetRequested,TResult Function( ProfileFetchRequested value)?  profileFetchRequested,TResult Function( LogoutRequested value)?  logoutRequested,TResult Function( DeleteAccountRequested value)?  deleteAccountRequested,TResult Function( GendersFetchRequested value)?  gendersFetchRequested,TResult Function( CountriesFetchRequested value)?  countriesFetchRequested,TResult Function( TermsFetchRequested value)?  termsFetchRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AuthUserTypeSet() when userTypeSet != null:
return userTypeSet(_that);case AuthPendingEmailSet() when pendingEmailSet != null:
return pendingEmailSet(_that);case RegisterCandidateRequested() when registerCandidateRequested != null:
return registerCandidateRequested(_that);case RegisterCompanyRequested() when registerCompanyRequested != null:
return registerCompanyRequested(_that);case LoginRequested() when loginRequested != null:
return loginRequested(_that);case OtpVerifyRequested() when otpVerifyRequested != null:
return otpVerifyRequested(_that);case OtpResendRequested() when otpResendRequested != null:
return otpResendRequested(_that);case ResetOtpResendRequested() when resetOtpResendRequested != null:
return resetOtpResendRequested(_that);case ForgotPasswordRequested() when forgotPasswordRequested != null:
return forgotPasswordRequested(_that);case ResetOtpVerifyRequested() when resetOtpVerifyRequested != null:
return resetOtpVerifyRequested(_that);case PasswordResetRequested() when passwordResetRequested != null:
return passwordResetRequested(_that);case ProfileFetchRequested() when profileFetchRequested != null:
return profileFetchRequested(_that);case LogoutRequested() when logoutRequested != null:
return logoutRequested(_that);case DeleteAccountRequested() when deleteAccountRequested != null:
return deleteAccountRequested(_that);case GendersFetchRequested() when gendersFetchRequested != null:
return gendersFetchRequested(_that);case CountriesFetchRequested() when countriesFetchRequested != null:
return countriesFetchRequested(_that);case TermsFetchRequested() when termsFetchRequested != null:
return termsFetchRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AuthUserTypeSet value)  userTypeSet,required TResult Function( AuthPendingEmailSet value)  pendingEmailSet,required TResult Function( RegisterCandidateRequested value)  registerCandidateRequested,required TResult Function( RegisterCompanyRequested value)  registerCompanyRequested,required TResult Function( LoginRequested value)  loginRequested,required TResult Function( OtpVerifyRequested value)  otpVerifyRequested,required TResult Function( OtpResendRequested value)  otpResendRequested,required TResult Function( ResetOtpResendRequested value)  resetOtpResendRequested,required TResult Function( ForgotPasswordRequested value)  forgotPasswordRequested,required TResult Function( ResetOtpVerifyRequested value)  resetOtpVerifyRequested,required TResult Function( PasswordResetRequested value)  passwordResetRequested,required TResult Function( ProfileFetchRequested value)  profileFetchRequested,required TResult Function( LogoutRequested value)  logoutRequested,required TResult Function( DeleteAccountRequested value)  deleteAccountRequested,required TResult Function( GendersFetchRequested value)  gendersFetchRequested,required TResult Function( CountriesFetchRequested value)  countriesFetchRequested,required TResult Function( TermsFetchRequested value)  termsFetchRequested,}){
final _that = this;
switch (_that) {
case AuthUserTypeSet():
return userTypeSet(_that);case AuthPendingEmailSet():
return pendingEmailSet(_that);case RegisterCandidateRequested():
return registerCandidateRequested(_that);case RegisterCompanyRequested():
return registerCompanyRequested(_that);case LoginRequested():
return loginRequested(_that);case OtpVerifyRequested():
return otpVerifyRequested(_that);case OtpResendRequested():
return otpResendRequested(_that);case ResetOtpResendRequested():
return resetOtpResendRequested(_that);case ForgotPasswordRequested():
return forgotPasswordRequested(_that);case ResetOtpVerifyRequested():
return resetOtpVerifyRequested(_that);case PasswordResetRequested():
return passwordResetRequested(_that);case ProfileFetchRequested():
return profileFetchRequested(_that);case LogoutRequested():
return logoutRequested(_that);case DeleteAccountRequested():
return deleteAccountRequested(_that);case GendersFetchRequested():
return gendersFetchRequested(_that);case CountriesFetchRequested():
return countriesFetchRequested(_that);case TermsFetchRequested():
return termsFetchRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AuthUserTypeSet value)?  userTypeSet,TResult? Function( AuthPendingEmailSet value)?  pendingEmailSet,TResult? Function( RegisterCandidateRequested value)?  registerCandidateRequested,TResult? Function( RegisterCompanyRequested value)?  registerCompanyRequested,TResult? Function( LoginRequested value)?  loginRequested,TResult? Function( OtpVerifyRequested value)?  otpVerifyRequested,TResult? Function( OtpResendRequested value)?  otpResendRequested,TResult? Function( ResetOtpResendRequested value)?  resetOtpResendRequested,TResult? Function( ForgotPasswordRequested value)?  forgotPasswordRequested,TResult? Function( ResetOtpVerifyRequested value)?  resetOtpVerifyRequested,TResult? Function( PasswordResetRequested value)?  passwordResetRequested,TResult? Function( ProfileFetchRequested value)?  profileFetchRequested,TResult? Function( LogoutRequested value)?  logoutRequested,TResult? Function( DeleteAccountRequested value)?  deleteAccountRequested,TResult? Function( GendersFetchRequested value)?  gendersFetchRequested,TResult? Function( CountriesFetchRequested value)?  countriesFetchRequested,TResult? Function( TermsFetchRequested value)?  termsFetchRequested,}){
final _that = this;
switch (_that) {
case AuthUserTypeSet() when userTypeSet != null:
return userTypeSet(_that);case AuthPendingEmailSet() when pendingEmailSet != null:
return pendingEmailSet(_that);case RegisterCandidateRequested() when registerCandidateRequested != null:
return registerCandidateRequested(_that);case RegisterCompanyRequested() when registerCompanyRequested != null:
return registerCompanyRequested(_that);case LoginRequested() when loginRequested != null:
return loginRequested(_that);case OtpVerifyRequested() when otpVerifyRequested != null:
return otpVerifyRequested(_that);case OtpResendRequested() when otpResendRequested != null:
return otpResendRequested(_that);case ResetOtpResendRequested() when resetOtpResendRequested != null:
return resetOtpResendRequested(_that);case ForgotPasswordRequested() when forgotPasswordRequested != null:
return forgotPasswordRequested(_that);case ResetOtpVerifyRequested() when resetOtpVerifyRequested != null:
return resetOtpVerifyRequested(_that);case PasswordResetRequested() when passwordResetRequested != null:
return passwordResetRequested(_that);case ProfileFetchRequested() when profileFetchRequested != null:
return profileFetchRequested(_that);case LogoutRequested() when logoutRequested != null:
return logoutRequested(_that);case DeleteAccountRequested() when deleteAccountRequested != null:
return deleteAccountRequested(_that);case GendersFetchRequested() when gendersFetchRequested != null:
return gendersFetchRequested(_that);case CountriesFetchRequested() when countriesFetchRequested != null:
return countriesFetchRequested(_that);case TermsFetchRequested() when termsFetchRequested != null:
return termsFetchRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UserType userType)?  userTypeSet,TResult Function( String email)?  pendingEmailSet,TResult Function( RegisterCandidateParams params)?  registerCandidateRequested,TResult Function( RegisterCompanyParams params)?  registerCompanyRequested,TResult Function( String email,  String password,  UserType? fallbackUserType)?  loginRequested,TResult Function( String email,  String code,  UserType? userType)?  otpVerifyRequested,TResult Function( String email,  bool isAutoResend)?  otpResendRequested,TResult Function( String email)?  resetOtpResendRequested,TResult Function( String email)?  forgotPasswordRequested,TResult Function( String email,  String code)?  resetOtpVerifyRequested,TResult Function( ResetPasswordParams params)?  passwordResetRequested,TResult Function()?  profileFetchRequested,TResult Function( Completer<void>? completion)?  logoutRequested,TResult Function( Completer<bool>? completion)?  deleteAccountRequested,TResult Function()?  gendersFetchRequested,TResult Function()?  countriesFetchRequested,TResult Function()?  termsFetchRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AuthUserTypeSet() when userTypeSet != null:
return userTypeSet(_that.userType);case AuthPendingEmailSet() when pendingEmailSet != null:
return pendingEmailSet(_that.email);case RegisterCandidateRequested() when registerCandidateRequested != null:
return registerCandidateRequested(_that.params);case RegisterCompanyRequested() when registerCompanyRequested != null:
return registerCompanyRequested(_that.params);case LoginRequested() when loginRequested != null:
return loginRequested(_that.email,_that.password,_that.fallbackUserType);case OtpVerifyRequested() when otpVerifyRequested != null:
return otpVerifyRequested(_that.email,_that.code,_that.userType);case OtpResendRequested() when otpResendRequested != null:
return otpResendRequested(_that.email,_that.isAutoResend);case ResetOtpResendRequested() when resetOtpResendRequested != null:
return resetOtpResendRequested(_that.email);case ForgotPasswordRequested() when forgotPasswordRequested != null:
return forgotPasswordRequested(_that.email);case ResetOtpVerifyRequested() when resetOtpVerifyRequested != null:
return resetOtpVerifyRequested(_that.email,_that.code);case PasswordResetRequested() when passwordResetRequested != null:
return passwordResetRequested(_that.params);case ProfileFetchRequested() when profileFetchRequested != null:
return profileFetchRequested();case LogoutRequested() when logoutRequested != null:
return logoutRequested(_that.completion);case DeleteAccountRequested() when deleteAccountRequested != null:
return deleteAccountRequested(_that.completion);case GendersFetchRequested() when gendersFetchRequested != null:
return gendersFetchRequested();case CountriesFetchRequested() when countriesFetchRequested != null:
return countriesFetchRequested();case TermsFetchRequested() when termsFetchRequested != null:
return termsFetchRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UserType userType)  userTypeSet,required TResult Function( String email)  pendingEmailSet,required TResult Function( RegisterCandidateParams params)  registerCandidateRequested,required TResult Function( RegisterCompanyParams params)  registerCompanyRequested,required TResult Function( String email,  String password,  UserType? fallbackUserType)  loginRequested,required TResult Function( String email,  String code,  UserType? userType)  otpVerifyRequested,required TResult Function( String email,  bool isAutoResend)  otpResendRequested,required TResult Function( String email)  resetOtpResendRequested,required TResult Function( String email)  forgotPasswordRequested,required TResult Function( String email,  String code)  resetOtpVerifyRequested,required TResult Function( ResetPasswordParams params)  passwordResetRequested,required TResult Function()  profileFetchRequested,required TResult Function( Completer<void>? completion)  logoutRequested,required TResult Function( Completer<bool>? completion)  deleteAccountRequested,required TResult Function()  gendersFetchRequested,required TResult Function()  countriesFetchRequested,required TResult Function()  termsFetchRequested,}) {final _that = this;
switch (_that) {
case AuthUserTypeSet():
return userTypeSet(_that.userType);case AuthPendingEmailSet():
return pendingEmailSet(_that.email);case RegisterCandidateRequested():
return registerCandidateRequested(_that.params);case RegisterCompanyRequested():
return registerCompanyRequested(_that.params);case LoginRequested():
return loginRequested(_that.email,_that.password,_that.fallbackUserType);case OtpVerifyRequested():
return otpVerifyRequested(_that.email,_that.code,_that.userType);case OtpResendRequested():
return otpResendRequested(_that.email,_that.isAutoResend);case ResetOtpResendRequested():
return resetOtpResendRequested(_that.email);case ForgotPasswordRequested():
return forgotPasswordRequested(_that.email);case ResetOtpVerifyRequested():
return resetOtpVerifyRequested(_that.email,_that.code);case PasswordResetRequested():
return passwordResetRequested(_that.params);case ProfileFetchRequested():
return profileFetchRequested();case LogoutRequested():
return logoutRequested(_that.completion);case DeleteAccountRequested():
return deleteAccountRequested(_that.completion);case GendersFetchRequested():
return gendersFetchRequested();case CountriesFetchRequested():
return countriesFetchRequested();case TermsFetchRequested():
return termsFetchRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UserType userType)?  userTypeSet,TResult? Function( String email)?  pendingEmailSet,TResult? Function( RegisterCandidateParams params)?  registerCandidateRequested,TResult? Function( RegisterCompanyParams params)?  registerCompanyRequested,TResult? Function( String email,  String password,  UserType? fallbackUserType)?  loginRequested,TResult? Function( String email,  String code,  UserType? userType)?  otpVerifyRequested,TResult? Function( String email,  bool isAutoResend)?  otpResendRequested,TResult? Function( String email)?  resetOtpResendRequested,TResult? Function( String email)?  forgotPasswordRequested,TResult? Function( String email,  String code)?  resetOtpVerifyRequested,TResult? Function( ResetPasswordParams params)?  passwordResetRequested,TResult? Function()?  profileFetchRequested,TResult? Function( Completer<void>? completion)?  logoutRequested,TResult? Function( Completer<bool>? completion)?  deleteAccountRequested,TResult? Function()?  gendersFetchRequested,TResult? Function()?  countriesFetchRequested,TResult? Function()?  termsFetchRequested,}) {final _that = this;
switch (_that) {
case AuthUserTypeSet() when userTypeSet != null:
return userTypeSet(_that.userType);case AuthPendingEmailSet() when pendingEmailSet != null:
return pendingEmailSet(_that.email);case RegisterCandidateRequested() when registerCandidateRequested != null:
return registerCandidateRequested(_that.params);case RegisterCompanyRequested() when registerCompanyRequested != null:
return registerCompanyRequested(_that.params);case LoginRequested() when loginRequested != null:
return loginRequested(_that.email,_that.password,_that.fallbackUserType);case OtpVerifyRequested() when otpVerifyRequested != null:
return otpVerifyRequested(_that.email,_that.code,_that.userType);case OtpResendRequested() when otpResendRequested != null:
return otpResendRequested(_that.email,_that.isAutoResend);case ResetOtpResendRequested() when resetOtpResendRequested != null:
return resetOtpResendRequested(_that.email);case ForgotPasswordRequested() when forgotPasswordRequested != null:
return forgotPasswordRequested(_that.email);case ResetOtpVerifyRequested() when resetOtpVerifyRequested != null:
return resetOtpVerifyRequested(_that.email,_that.code);case PasswordResetRequested() when passwordResetRequested != null:
return passwordResetRequested(_that.params);case ProfileFetchRequested() when profileFetchRequested != null:
return profileFetchRequested();case LogoutRequested() when logoutRequested != null:
return logoutRequested(_that.completion);case DeleteAccountRequested() when deleteAccountRequested != null:
return deleteAccountRequested(_that.completion);case GendersFetchRequested() when gendersFetchRequested != null:
return gendersFetchRequested();case CountriesFetchRequested() when countriesFetchRequested != null:
return countriesFetchRequested();case TermsFetchRequested() when termsFetchRequested != null:
return termsFetchRequested();case _:
  return null;

}
}

}

/// @nodoc


class AuthUserTypeSet implements AuthEvent {
  const AuthUserTypeSet(this.userType);
  

 final  UserType userType;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthUserTypeSetCopyWith<AuthUserTypeSet> get copyWith => _$AuthUserTypeSetCopyWithImpl<AuthUserTypeSet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthUserTypeSet&&(identical(other.userType, userType) || other.userType == userType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userType);
}

@override
String toString() {
    return 'AuthEvent.userTypeSet(userType: $userType)';
}


}

/// @nodoc
abstract mixin class $AuthUserTypeSetCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $AuthUserTypeSetCopyWith(AuthUserTypeSet value, $Res Function(AuthUserTypeSet) _then) = _$AuthUserTypeSetCopyWithImpl;
@useResult
$Res call({
 UserType userType
});




}
/// @nodoc
class _$AuthUserTypeSetCopyWithImpl<$Res>
    implements $AuthUserTypeSetCopyWith<$Res> {
  _$AuthUserTypeSetCopyWithImpl(this._self, this._then);

  final AuthUserTypeSet _self;
  final $Res Function(AuthUserTypeSet) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userType = null,}) {
  return _then(AuthUserTypeSet(
null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,
  ));
}


}

/// @nodoc


class AuthPendingEmailSet implements AuthEvent {
  const AuthPendingEmailSet(this.email);
  

 final  String email;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthPendingEmailSetCopyWith<AuthPendingEmailSet> get copyWith => _$AuthPendingEmailSetCopyWithImpl<AuthPendingEmailSet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthPendingEmailSet&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'AuthEvent.pendingEmailSet(email: $email)';
}


}

/// @nodoc
abstract mixin class $AuthPendingEmailSetCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $AuthPendingEmailSetCopyWith(AuthPendingEmailSet value, $Res Function(AuthPendingEmailSet) _then) = _$AuthPendingEmailSetCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class _$AuthPendingEmailSetCopyWithImpl<$Res>
    implements $AuthPendingEmailSetCopyWith<$Res> {
  _$AuthPendingEmailSetCopyWithImpl(this._self, this._then);

  final AuthPendingEmailSet _self;
  final $Res Function(AuthPendingEmailSet) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(AuthPendingEmailSet(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RegisterCandidateRequested implements AuthEvent {
  const RegisterCandidateRequested(this.params);
  

 final  RegisterCandidateParams params;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterCandidateRequestedCopyWith<RegisterCandidateRequested> get copyWith => _$RegisterCandidateRequestedCopyWithImpl<RegisterCandidateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterCandidateRequested&&(identical(other.params, params) || other.params == params));
}


@override
int get hashCode {
    return Object.hash(runtimeType,params);
}

@override
String toString() {
    return 'AuthEvent.registerCandidateRequested(params: $params)';
}


}

/// @nodoc
abstract mixin class $RegisterCandidateRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $RegisterCandidateRequestedCopyWith(RegisterCandidateRequested value, $Res Function(RegisterCandidateRequested) _then) = _$RegisterCandidateRequestedCopyWithImpl;
@useResult
$Res call({
 RegisterCandidateParams params
});


$RegisterCandidateParamsCopyWith<$Res> get params;

}
/// @nodoc
class _$RegisterCandidateRequestedCopyWithImpl<$Res>
    implements $RegisterCandidateRequestedCopyWith<$Res> {
  _$RegisterCandidateRequestedCopyWithImpl(this._self, this._then);

  final RegisterCandidateRequested _self;
  final $Res Function(RegisterCandidateRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(RegisterCandidateRequested(
null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as RegisterCandidateParams,
  ));
}

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegisterCandidateParamsCopyWith<$Res> get params {
  
  return $RegisterCandidateParamsCopyWith<$Res>(_self.params, (value) {
    return _then(_self.copyWith(params: value));
  });
}
}

/// @nodoc


class RegisterCompanyRequested implements AuthEvent {
  const RegisterCompanyRequested(this.params);
  

 final  RegisterCompanyParams params;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterCompanyRequestedCopyWith<RegisterCompanyRequested> get copyWith => _$RegisterCompanyRequestedCopyWithImpl<RegisterCompanyRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterCompanyRequested&&(identical(other.params, params) || other.params == params));
}


@override
int get hashCode {
    return Object.hash(runtimeType,params);
}

@override
String toString() {
    return 'AuthEvent.registerCompanyRequested(params: $params)';
}


}

/// @nodoc
abstract mixin class $RegisterCompanyRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $RegisterCompanyRequestedCopyWith(RegisterCompanyRequested value, $Res Function(RegisterCompanyRequested) _then) = _$RegisterCompanyRequestedCopyWithImpl;
@useResult
$Res call({
 RegisterCompanyParams params
});


$RegisterCompanyParamsCopyWith<$Res> get params;

}
/// @nodoc
class _$RegisterCompanyRequestedCopyWithImpl<$Res>
    implements $RegisterCompanyRequestedCopyWith<$Res> {
  _$RegisterCompanyRequestedCopyWithImpl(this._self, this._then);

  final RegisterCompanyRequested _self;
  final $Res Function(RegisterCompanyRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(RegisterCompanyRequested(
null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as RegisterCompanyParams,
  ));
}

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegisterCompanyParamsCopyWith<$Res> get params {
  
  return $RegisterCompanyParamsCopyWith<$Res>(_self.params, (value) {
    return _then(_self.copyWith(params: value));
  });
}
}

/// @nodoc


class LoginRequested implements AuthEvent {
  const LoginRequested({required this.email, required this.password, this.fallbackUserType});
  

 final  String email;
 final  String password;
 final  UserType? fallbackUserType;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginRequestedCopyWith<LoginRequested> get copyWith => _$LoginRequestedCopyWithImpl<LoginRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginRequested&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.fallbackUserType, fallbackUserType) || other.fallbackUserType == fallbackUserType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,password,fallbackUserType);
}

@override
String toString() {
    return 'AuthEvent.loginRequested(email: $email, password: $password, fallbackUserType: $fallbackUserType)';
}


}

/// @nodoc
abstract mixin class $LoginRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $LoginRequestedCopyWith(LoginRequested value, $Res Function(LoginRequested) _then) = _$LoginRequestedCopyWithImpl;
@useResult
$Res call({
 String email, String password, UserType? fallbackUserType
});




}
/// @nodoc
class _$LoginRequestedCopyWithImpl<$Res>
    implements $LoginRequestedCopyWith<$Res> {
  _$LoginRequestedCopyWithImpl(this._self, this._then);

  final LoginRequested _self;
  final $Res Function(LoginRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,Object? fallbackUserType = freezed,}) {
  return _then(LoginRequested(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,fallbackUserType: freezed == fallbackUserType ? _self.fallbackUserType : fallbackUserType // ignore: cast_nullable_to_non_nullable
as UserType?,
  ));
}


}

/// @nodoc


class OtpVerifyRequested implements AuthEvent {
  const OtpVerifyRequested({required this.email, required this.code, this.userType});
  

 final  String email;
 final  String code;
 final  UserType? userType;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtpVerifyRequestedCopyWith<OtpVerifyRequested> get copyWith => _$OtpVerifyRequestedCopyWithImpl<OtpVerifyRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpVerifyRequested&&(identical(other.email, email) || other.email == email)&&(identical(other.code, code) || other.code == code)&&(identical(other.userType, userType) || other.userType == userType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,code,userType);
}

@override
String toString() {
    return 'AuthEvent.otpVerifyRequested(email: $email, code: $code, userType: $userType)';
}


}

/// @nodoc
abstract mixin class $OtpVerifyRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $OtpVerifyRequestedCopyWith(OtpVerifyRequested value, $Res Function(OtpVerifyRequested) _then) = _$OtpVerifyRequestedCopyWithImpl;
@useResult
$Res call({
 String email, String code, UserType? userType
});




}
/// @nodoc
class _$OtpVerifyRequestedCopyWithImpl<$Res>
    implements $OtpVerifyRequestedCopyWith<$Res> {
  _$OtpVerifyRequestedCopyWithImpl(this._self, this._then);

  final OtpVerifyRequested _self;
  final $Res Function(OtpVerifyRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? code = null,Object? userType = freezed,}) {
  return _then(OtpVerifyRequested(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType?,
  ));
}


}

/// @nodoc


class OtpResendRequested implements AuthEvent {
  const OtpResendRequested(this.email, {this.isAutoResend = false});
  

 final  String email;
@JsonKey() final  bool isAutoResend;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtpResendRequestedCopyWith<OtpResendRequested> get copyWith => _$OtpResendRequestedCopyWithImpl<OtpResendRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpResendRequested&&(identical(other.email, email) || other.email == email)&&(identical(other.isAutoResend, isAutoResend) || other.isAutoResend == isAutoResend));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,isAutoResend);
}

@override
String toString() {
    return 'AuthEvent.otpResendRequested(email: $email, isAutoResend: $isAutoResend)';
}


}

/// @nodoc
abstract mixin class $OtpResendRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $OtpResendRequestedCopyWith(OtpResendRequested value, $Res Function(OtpResendRequested) _then) = _$OtpResendRequestedCopyWithImpl;
@useResult
$Res call({
 String email, bool isAutoResend
});




}
/// @nodoc
class _$OtpResendRequestedCopyWithImpl<$Res>
    implements $OtpResendRequestedCopyWith<$Res> {
  _$OtpResendRequestedCopyWithImpl(this._self, this._then);

  final OtpResendRequested _self;
  final $Res Function(OtpResendRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? isAutoResend = null,}) {
  return _then(OtpResendRequested(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isAutoResend: null == isAutoResend ? _self.isAutoResend : isAutoResend // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ResetOtpResendRequested implements AuthEvent {
  const ResetOtpResendRequested(this.email);
  

 final  String email;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetOtpResendRequestedCopyWith<ResetOtpResendRequested> get copyWith => _$ResetOtpResendRequestedCopyWithImpl<ResetOtpResendRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetOtpResendRequested&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'AuthEvent.resetOtpResendRequested(email: $email)';
}


}

/// @nodoc
abstract mixin class $ResetOtpResendRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $ResetOtpResendRequestedCopyWith(ResetOtpResendRequested value, $Res Function(ResetOtpResendRequested) _then) = _$ResetOtpResendRequestedCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class _$ResetOtpResendRequestedCopyWithImpl<$Res>
    implements $ResetOtpResendRequestedCopyWith<$Res> {
  _$ResetOtpResendRequestedCopyWithImpl(this._self, this._then);

  final ResetOtpResendRequested _self;
  final $Res Function(ResetOtpResendRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(ResetOtpResendRequested(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ForgotPasswordRequested implements AuthEvent {
  const ForgotPasswordRequested(this.email);
  

 final  String email;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgotPasswordRequestedCopyWith<ForgotPasswordRequested> get copyWith => _$ForgotPasswordRequestedCopyWithImpl<ForgotPasswordRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPasswordRequested&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'AuthEvent.forgotPasswordRequested(email: $email)';
}


}

/// @nodoc
abstract mixin class $ForgotPasswordRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $ForgotPasswordRequestedCopyWith(ForgotPasswordRequested value, $Res Function(ForgotPasswordRequested) _then) = _$ForgotPasswordRequestedCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class _$ForgotPasswordRequestedCopyWithImpl<$Res>
    implements $ForgotPasswordRequestedCopyWith<$Res> {
  _$ForgotPasswordRequestedCopyWithImpl(this._self, this._then);

  final ForgotPasswordRequested _self;
  final $Res Function(ForgotPasswordRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(ForgotPasswordRequested(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ResetOtpVerifyRequested implements AuthEvent {
  const ResetOtpVerifyRequested({required this.email, required this.code});
  

 final  String email;
 final  String code;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetOtpVerifyRequestedCopyWith<ResetOtpVerifyRequested> get copyWith => _$ResetOtpVerifyRequestedCopyWithImpl<ResetOtpVerifyRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetOtpVerifyRequested&&(identical(other.email, email) || other.email == email)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,code);
}

@override
String toString() {
    return 'AuthEvent.resetOtpVerifyRequested(email: $email, code: $code)';
}


}

/// @nodoc
abstract mixin class $ResetOtpVerifyRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $ResetOtpVerifyRequestedCopyWith(ResetOtpVerifyRequested value, $Res Function(ResetOtpVerifyRequested) _then) = _$ResetOtpVerifyRequestedCopyWithImpl;
@useResult
$Res call({
 String email, String code
});




}
/// @nodoc
class _$ResetOtpVerifyRequestedCopyWithImpl<$Res>
    implements $ResetOtpVerifyRequestedCopyWith<$Res> {
  _$ResetOtpVerifyRequestedCopyWithImpl(this._self, this._then);

  final ResetOtpVerifyRequested _self;
  final $Res Function(ResetOtpVerifyRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? code = null,}) {
  return _then(ResetOtpVerifyRequested(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class PasswordResetRequested implements AuthEvent {
  const PasswordResetRequested(this.params);
  

 final  ResetPasswordParams params;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordResetRequestedCopyWith<PasswordResetRequested> get copyWith => _$PasswordResetRequestedCopyWithImpl<PasswordResetRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordResetRequested&&(identical(other.params, params) || other.params == params));
}


@override
int get hashCode {
    return Object.hash(runtimeType,params);
}

@override
String toString() {
    return 'AuthEvent.passwordResetRequested(params: $params)';
}


}

/// @nodoc
abstract mixin class $PasswordResetRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $PasswordResetRequestedCopyWith(PasswordResetRequested value, $Res Function(PasswordResetRequested) _then) = _$PasswordResetRequestedCopyWithImpl;
@useResult
$Res call({
 ResetPasswordParams params
});


$ResetPasswordParamsCopyWith<$Res> get params;

}
/// @nodoc
class _$PasswordResetRequestedCopyWithImpl<$Res>
    implements $PasswordResetRequestedCopyWith<$Res> {
  _$PasswordResetRequestedCopyWithImpl(this._self, this._then);

  final PasswordResetRequested _self;
  final $Res Function(PasswordResetRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? params = null,}) {
  return _then(PasswordResetRequested(
null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as ResetPasswordParams,
  ));
}

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResetPasswordParamsCopyWith<$Res> get params {
  
  return $ResetPasswordParamsCopyWith<$Res>(_self.params, (value) {
    return _then(_self.copyWith(params: value));
  });
}
}

/// @nodoc


class ProfileFetchRequested implements AuthEvent {
  const ProfileFetchRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileFetchRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthEvent.profileFetchRequested()';
}


}




/// @nodoc


class LogoutRequested implements AuthEvent {
  const LogoutRequested({this.completion});
  

 final  Completer<void>? completion;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogoutRequestedCopyWith<LogoutRequested> get copyWith => _$LogoutRequestedCopyWithImpl<LogoutRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LogoutRequested&&(identical(other.completion, completion) || other.completion == completion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,completion);
}

@override
String toString() {
    return 'AuthEvent.logoutRequested(completion: $completion)';
}


}

/// @nodoc
abstract mixin class $LogoutRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $LogoutRequestedCopyWith(LogoutRequested value, $Res Function(LogoutRequested) _then) = _$LogoutRequestedCopyWithImpl;
@useResult
$Res call({
 Completer<void>? completion
});




}
/// @nodoc
class _$LogoutRequestedCopyWithImpl<$Res>
    implements $LogoutRequestedCopyWith<$Res> {
  _$LogoutRequestedCopyWithImpl(this._self, this._then);

  final LogoutRequested _self;
  final $Res Function(LogoutRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? completion = freezed,}) {
  return _then(LogoutRequested(
completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<void>?,
  ));
}


}

/// @nodoc


class DeleteAccountRequested implements AuthEvent {
  const DeleteAccountRequested({this.completion});
  

 final  Completer<bool>? completion;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteAccountRequestedCopyWith<DeleteAccountRequested> get copyWith => _$DeleteAccountRequestedCopyWithImpl<DeleteAccountRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteAccountRequested&&(identical(other.completion, completion) || other.completion == completion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,completion);
}

@override
String toString() {
    return 'AuthEvent.deleteAccountRequested(completion: $completion)';
}


}

/// @nodoc
abstract mixin class $DeleteAccountRequestedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $DeleteAccountRequestedCopyWith(DeleteAccountRequested value, $Res Function(DeleteAccountRequested) _then) = _$DeleteAccountRequestedCopyWithImpl;
@useResult
$Res call({
 Completer<bool>? completion
});




}
/// @nodoc
class _$DeleteAccountRequestedCopyWithImpl<$Res>
    implements $DeleteAccountRequestedCopyWith<$Res> {
  _$DeleteAccountRequestedCopyWithImpl(this._self, this._then);

  final DeleteAccountRequested _self;
  final $Res Function(DeleteAccountRequested) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? completion = freezed,}) {
  return _then(DeleteAccountRequested(
completion: freezed == completion ? _self.completion : completion // ignore: cast_nullable_to_non_nullable
as Completer<bool>?,
  ));
}


}

/// @nodoc


class GendersFetchRequested implements AuthEvent {
  const GendersFetchRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GendersFetchRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthEvent.gendersFetchRequested()';
}


}




/// @nodoc


class CountriesFetchRequested implements AuthEvent {
  const CountriesFetchRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountriesFetchRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthEvent.countriesFetchRequested()';
}


}




/// @nodoc


class TermsFetchRequested implements AuthEvent {
  const TermsFetchRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TermsFetchRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthEvent.termsFetchRequested()';
}


}




// dart format on
