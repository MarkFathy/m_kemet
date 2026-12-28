// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {

 AuthStatus get status; AuthEntity? get authEntity; UserEntity? get user; AuthFailure? get failure; AuthFeedback? get feedback; String? get pendingEmail; UserType? get userType; bool get shouldAutoResendOtp; int? get otpCooldownSeconds; List<GenderEntity> get genders; bool get gendersLoading; List<CountryEntity> get countries; bool get countriesLoading; bool get resendOtpLoading; bool get resetPasswordLoading; List<TermEntity> get terms; bool get termsLoading;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AuthState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.authEntity, _this.authEntity) || other.authEntity == _this.authEntity)&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback)&&(identical(other.pendingEmail, _this.pendingEmail) || other.pendingEmail == _this.pendingEmail)&&(identical(other.userType, _this.userType) || other.userType == _this.userType)&&(identical(other.shouldAutoResendOtp, _this.shouldAutoResendOtp) || other.shouldAutoResendOtp == _this.shouldAutoResendOtp)&&(identical(other.otpCooldownSeconds, _this.otpCooldownSeconds) || other.otpCooldownSeconds == _this.otpCooldownSeconds)&&const DeepCollectionEquality().equals(other.genders, _this.genders)&&(identical(other.gendersLoading, _this.gendersLoading) || other.gendersLoading == _this.gendersLoading)&&const DeepCollectionEquality().equals(other.countries, _this.countries)&&(identical(other.countriesLoading, _this.countriesLoading) || other.countriesLoading == _this.countriesLoading)&&(identical(other.resendOtpLoading, _this.resendOtpLoading) || other.resendOtpLoading == _this.resendOtpLoading)&&(identical(other.resetPasswordLoading, _this.resetPasswordLoading) || other.resetPasswordLoading == _this.resetPasswordLoading)&&const DeepCollectionEquality().equals(other.terms, _this.terms)&&(identical(other.termsLoading, _this.termsLoading) || other.termsLoading == _this.termsLoading));
}


@override
int get hashCode {
  final _this = this as AuthState;
  return Object.hash(runtimeType,_this.status,_this.authEntity,_this.user,_this.failure,_this.feedback,_this.pendingEmail,_this.userType,_this.shouldAutoResendOtp,_this.otpCooldownSeconds,const DeepCollectionEquality().hash(_this.genders),_this.gendersLoading,const DeepCollectionEquality().hash(_this.countries),_this.countriesLoading,_this.resendOtpLoading,_this.resetPasswordLoading,const DeepCollectionEquality().hash(_this.terms),_this.termsLoading);
}

@override
String toString() {
  final _this = this as AuthState;
  return 'AuthState(status: ${_this.status}, authEntity: ${_this.authEntity}, user: ${_this.user}, failure: ${_this.failure}, feedback: ${_this.feedback}, pendingEmail: ${_this.pendingEmail}, userType: ${_this.userType}, shouldAutoResendOtp: ${_this.shouldAutoResendOtp}, otpCooldownSeconds: ${_this.otpCooldownSeconds}, genders: ${_this.genders}, gendersLoading: ${_this.gendersLoading}, countries: ${_this.countries}, countriesLoading: ${_this.countriesLoading}, resendOtpLoading: ${_this.resendOtpLoading}, resetPasswordLoading: ${_this.resetPasswordLoading}, terms: ${_this.terms}, termsLoading: ${_this.termsLoading})';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 AuthStatus status, AuthEntity? authEntity, UserEntity? user, AuthFailure? failure, AuthFeedback? feedback, String? pendingEmail, UserType? userType, bool shouldAutoResendOtp, int? otpCooldownSeconds, List<GenderEntity> genders, bool gendersLoading, List<CountryEntity> countries, bool countriesLoading, bool resendOtpLoading, bool resetPasswordLoading, List<TermEntity> terms, bool termsLoading
});


$AuthEntityCopyWith<$Res>? get authEntity;$UserEntityCopyWith<$Res>? get user;$AuthFailureCopyWith<$Res>? get failure;$AuthFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? authEntity = freezed,Object? user = freezed,Object? failure = freezed,Object? feedback = freezed,Object? pendingEmail = freezed,Object? userType = freezed,Object? shouldAutoResendOtp = null,Object? otpCooldownSeconds = freezed,Object? genders = null,Object? gendersLoading = null,Object? countries = null,Object? countriesLoading = null,Object? resendOtpLoading = null,Object? resetPasswordLoading = null,Object? terms = null,Object? termsLoading = null,}) {
  return _then(AuthState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthStatus,authEntity: freezed == authEntity ? _self.authEntity : authEntity // ignore: cast_nullable_to_non_nullable
as AuthEntity?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AuthFailure?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as AuthFeedback?,pendingEmail: freezed == pendingEmail ? _self.pendingEmail : pendingEmail // ignore: cast_nullable_to_non_nullable
as String?,userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType?,shouldAutoResendOtp: null == shouldAutoResendOtp ? _self.shouldAutoResendOtp : shouldAutoResendOtp // ignore: cast_nullable_to_non_nullable
as bool,otpCooldownSeconds: freezed == otpCooldownSeconds ? _self.otpCooldownSeconds : otpCooldownSeconds // ignore: cast_nullable_to_non_nullable
as int?,genders: null == genders ? _self.genders : genders // ignore: cast_nullable_to_non_nullable
as List<GenderEntity>,gendersLoading: null == gendersLoading ? _self.gendersLoading : gendersLoading // ignore: cast_nullable_to_non_nullable
as bool,countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,countriesLoading: null == countriesLoading ? _self.countriesLoading : countriesLoading // ignore: cast_nullable_to_non_nullable
as bool,resendOtpLoading: null == resendOtpLoading ? _self.resendOtpLoading : resendOtpLoading // ignore: cast_nullable_to_non_nullable
as bool,resetPasswordLoading: null == resetPasswordLoading ? _self.resetPasswordLoading : resetPasswordLoading // ignore: cast_nullable_to_non_nullable
as bool,terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as List<TermEntity>,termsLoading: null == termsLoading ? _self.termsLoading : termsLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthEntityCopyWith<$Res>? get authEntity {
    if (_self.authEntity == null) {
    return null;
  }

  return $AuthEntityCopyWith<$Res>(_self.authEntity!, (value) {
    return _then(_self.copyWith(authEntity: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $AuthFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $AuthFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AuthStatus status,  AuthEntity? authEntity,  UserEntity? user,  AuthFailure? failure,  AuthFeedback? feedback,  String? pendingEmail,  UserType? userType,  bool shouldAutoResendOtp,  int? otpCooldownSeconds,  List<GenderEntity> genders,  bool gendersLoading,  List<CountryEntity> countries,  bool countriesLoading,  bool resendOtpLoading,  bool resetPasswordLoading,  List<TermEntity> terms,  bool termsLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.status,_that.authEntity,_that.user,_that.failure,_that.feedback,_that.pendingEmail,_that.userType,_that.shouldAutoResendOtp,_that.otpCooldownSeconds,_that.genders,_that.gendersLoading,_that.countries,_that.countriesLoading,_that.resendOtpLoading,_that.resetPasswordLoading,_that.terms,_that.termsLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AuthStatus status,  AuthEntity? authEntity,  UserEntity? user,  AuthFailure? failure,  AuthFeedback? feedback,  String? pendingEmail,  UserType? userType,  bool shouldAutoResendOtp,  int? otpCooldownSeconds,  List<GenderEntity> genders,  bool gendersLoading,  List<CountryEntity> countries,  bool countriesLoading,  bool resendOtpLoading,  bool resetPasswordLoading,  List<TermEntity> terms,  bool termsLoading)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.status,_that.authEntity,_that.user,_that.failure,_that.feedback,_that.pendingEmail,_that.userType,_that.shouldAutoResendOtp,_that.otpCooldownSeconds,_that.genders,_that.gendersLoading,_that.countries,_that.countriesLoading,_that.resendOtpLoading,_that.resetPasswordLoading,_that.terms,_that.termsLoading);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AuthStatus status,  AuthEntity? authEntity,  UserEntity? user,  AuthFailure? failure,  AuthFeedback? feedback,  String? pendingEmail,  UserType? userType,  bool shouldAutoResendOtp,  int? otpCooldownSeconds,  List<GenderEntity> genders,  bool gendersLoading,  List<CountryEntity> countries,  bool countriesLoading,  bool resendOtpLoading,  bool resetPasswordLoading,  List<TermEntity> terms,  bool termsLoading)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.status,_that.authEntity,_that.user,_that.failure,_that.feedback,_that.pendingEmail,_that.userType,_that.shouldAutoResendOtp,_that.otpCooldownSeconds,_that.genders,_that.gendersLoading,_that.countries,_that.countriesLoading,_that.resendOtpLoading,_that.resetPasswordLoading,_that.terms,_that.termsLoading);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState extends AuthState {
  const _AuthState({this.status = AuthStatus.initial, this.authEntity, this.user, this.failure, this.feedback, this.pendingEmail, this.userType, this.shouldAutoResendOtp = false, this.otpCooldownSeconds,  List<GenderEntity> genders = const <GenderEntity>[], this.gendersLoading = false,  List<CountryEntity> countries = const <CountryEntity>[], this.countriesLoading = false, this.resendOtpLoading = false, this.resetPasswordLoading = false,  List<TermEntity> terms = const <TermEntity>[], this.termsLoading = false}): _genders = genders,_countries = countries,_terms = terms,super._();
  

@override@JsonKey() final  AuthStatus status;
@override final  AuthEntity? authEntity;
@override final  UserEntity? user;
@override final  AuthFailure? failure;
@override final  AuthFeedback? feedback;
@override final  String? pendingEmail;
@override final  UserType? userType;
@override@JsonKey() final  bool shouldAutoResendOtp;
@override final  int? otpCooldownSeconds;
 final  List<GenderEntity> _genders;
@override@JsonKey() List<GenderEntity> get genders {
  if (_genders is EqualUnmodifiableListView) return _genders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genders);
}

@override@JsonKey() final  bool gendersLoading;
 final  List<CountryEntity> _countries;
@override@JsonKey() List<CountryEntity> get countries {
  if (_countries is EqualUnmodifiableListView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countries);
}

@override@JsonKey() final  bool countriesLoading;
@override@JsonKey() final  bool resendOtpLoading;
@override@JsonKey() final  bool resetPasswordLoading;
 final  List<TermEntity> _terms;
@override@JsonKey() List<TermEntity> get terms {
  if (_terms is EqualUnmodifiableListView) return _terms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_terms);
}

@override@JsonKey() final  bool termsLoading;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.status, status) || other.status == status)&&(identical(other.authEntity, authEntity) || other.authEntity == authEntity)&&(identical(other.user, user) || other.user == user)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.pendingEmail, pendingEmail) || other.pendingEmail == pendingEmail)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.shouldAutoResendOtp, shouldAutoResendOtp) || other.shouldAutoResendOtp == shouldAutoResendOtp)&&(identical(other.otpCooldownSeconds, otpCooldownSeconds) || other.otpCooldownSeconds == otpCooldownSeconds)&&const DeepCollectionEquality().equals(other.genders, _genders)&&(identical(other.gendersLoading, gendersLoading) || other.gendersLoading == gendersLoading)&&const DeepCollectionEquality().equals(other.countries, _countries)&&(identical(other.countriesLoading, countriesLoading) || other.countriesLoading == countriesLoading)&&(identical(other.resendOtpLoading, resendOtpLoading) || other.resendOtpLoading == resendOtpLoading)&&(identical(other.resetPasswordLoading, resetPasswordLoading) || other.resetPasswordLoading == resetPasswordLoading)&&const DeepCollectionEquality().equals(other.terms, _terms)&&(identical(other.termsLoading, termsLoading) || other.termsLoading == termsLoading));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,authEntity,user,failure,feedback,pendingEmail,userType,shouldAutoResendOtp,otpCooldownSeconds,const DeepCollectionEquality().hash(_genders),gendersLoading,const DeepCollectionEquality().hash(_countries),countriesLoading,resendOtpLoading,resetPasswordLoading,const DeepCollectionEquality().hash(_terms),termsLoading);
}

@override
String toString() {
    return 'AuthState(status: $status, authEntity: $authEntity, user: $user, failure: $failure, feedback: $feedback, pendingEmail: $pendingEmail, userType: $userType, shouldAutoResendOtp: $shouldAutoResendOtp, otpCooldownSeconds: $otpCooldownSeconds, genders: $genders, gendersLoading: $gendersLoading, countries: $countries, countriesLoading: $countriesLoading, resendOtpLoading: $resendOtpLoading, resetPasswordLoading: $resetPasswordLoading, terms: $terms, termsLoading: $termsLoading)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 AuthStatus status, AuthEntity? authEntity, UserEntity? user, AuthFailure? failure, AuthFeedback? feedback, String? pendingEmail, UserType? userType, bool shouldAutoResendOtp, int? otpCooldownSeconds, List<GenderEntity> genders, bool gendersLoading, List<CountryEntity> countries, bool countriesLoading, bool resendOtpLoading, bool resetPasswordLoading, List<TermEntity> terms, bool termsLoading
});


@override $AuthEntityCopyWith<$Res>? get authEntity;@override $UserEntityCopyWith<$Res>? get user;@override $AuthFailureCopyWith<$Res>? get failure;@override $AuthFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? authEntity = freezed,Object? user = freezed,Object? failure = freezed,Object? feedback = freezed,Object? pendingEmail = freezed,Object? userType = freezed,Object? shouldAutoResendOtp = null,Object? otpCooldownSeconds = freezed,Object? genders = null,Object? gendersLoading = null,Object? countries = null,Object? countriesLoading = null,Object? resendOtpLoading = null,Object? resetPasswordLoading = null,Object? terms = null,Object? termsLoading = null,}) {
  return _then(_AuthState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthStatus,authEntity: freezed == authEntity ? _self.authEntity : authEntity // ignore: cast_nullable_to_non_nullable
as AuthEntity?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AuthFailure?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as AuthFeedback?,pendingEmail: freezed == pendingEmail ? _self.pendingEmail : pendingEmail // ignore: cast_nullable_to_non_nullable
as String?,userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType?,shouldAutoResendOtp: null == shouldAutoResendOtp ? _self.shouldAutoResendOtp : shouldAutoResendOtp // ignore: cast_nullable_to_non_nullable
as bool,otpCooldownSeconds: freezed == otpCooldownSeconds ? _self.otpCooldownSeconds : otpCooldownSeconds // ignore: cast_nullable_to_non_nullable
as int?,genders: null == genders ? _self._genders : genders // ignore: cast_nullable_to_non_nullable
as List<GenderEntity>,gendersLoading: null == gendersLoading ? _self.gendersLoading : gendersLoading // ignore: cast_nullable_to_non_nullable
as bool,countries: null == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,countriesLoading: null == countriesLoading ? _self.countriesLoading : countriesLoading // ignore: cast_nullable_to_non_nullable
as bool,resendOtpLoading: null == resendOtpLoading ? _self.resendOtpLoading : resendOtpLoading // ignore: cast_nullable_to_non_nullable
as bool,resetPasswordLoading: null == resetPasswordLoading ? _self.resetPasswordLoading : resetPasswordLoading // ignore: cast_nullable_to_non_nullable
as bool,terms: null == terms ? _self._terms : terms // ignore: cast_nullable_to_non_nullable
as List<TermEntity>,termsLoading: null == termsLoading ? _self.termsLoading : termsLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthEntityCopyWith<$Res>? get authEntity {
    if (_self.authEntity == null) {
    return null;
  }

  return $AuthEntityCopyWith<$Res>(_self.authEntity!, (value) {
    return _then(_self.copyWith(authEntity: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $AuthFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $AuthFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
