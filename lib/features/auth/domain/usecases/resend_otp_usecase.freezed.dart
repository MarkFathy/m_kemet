// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resend_otp_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResendOtpParams {

 String get email;
/// Create a copy of ResendOtpParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResendOtpParamsCopyWith<ResendOtpParams> get copyWith => _$ResendOtpParamsCopyWithImpl<ResendOtpParams>(this as ResendOtpParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResendOtpParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResendOtpParams&&(identical(other.email, _this.email) || other.email == _this.email));
}


@override
int get hashCode {
  final _this = this as ResendOtpParams;
  return Object.hash(runtimeType,_this.email);
}

@override
String toString() {
  final _this = this as ResendOtpParams;
  return 'ResendOtpParams(email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $ResendOtpParamsCopyWith<$Res>  {
  factory $ResendOtpParamsCopyWith(ResendOtpParams value, $Res Function(ResendOtpParams) _then) = _$ResendOtpParamsCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class _$ResendOtpParamsCopyWithImpl<$Res>
    implements $ResendOtpParamsCopyWith<$Res> {
  _$ResendOtpParamsCopyWithImpl(this._self, this._then);

  final ResendOtpParams _self;
  final $Res Function(ResendOtpParams) _then;

/// Create a copy of ResendOtpParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,}) {
  return _then(ResendOtpParams(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResendOtpParams].
extension ResendOtpParamsPatterns on ResendOtpParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResendOtpParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResendOtpParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResendOtpParams value)  $default,){
final _that = this;
switch (_that) {
case _ResendOtpParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResendOtpParams value)?  $default,){
final _that = this;
switch (_that) {
case _ResendOtpParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResendOtpParams() when $default != null:
return $default(_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email)  $default,) {final _that = this;
switch (_that) {
case _ResendOtpParams():
return $default(_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email)?  $default,) {final _that = this;
switch (_that) {
case _ResendOtpParams() when $default != null:
return $default(_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _ResendOtpParams implements ResendOtpParams {
  const _ResendOtpParams({required this.email});
  

@override final  String email;

/// Create a copy of ResendOtpParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResendOtpParamsCopyWith<_ResendOtpParams> get copyWith => __$ResendOtpParamsCopyWithImpl<_ResendOtpParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResendOtpParams&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email);
}

@override
String toString() {
    return 'ResendOtpParams(email: $email)';
}


}

/// @nodoc
abstract mixin class _$ResendOtpParamsCopyWith<$Res> implements $ResendOtpParamsCopyWith<$Res> {
  factory _$ResendOtpParamsCopyWith(_ResendOtpParams value, $Res Function(_ResendOtpParams) _then) = __$ResendOtpParamsCopyWithImpl;
@override @useResult
$Res call({
 String email
});




}
/// @nodoc
class __$ResendOtpParamsCopyWithImpl<$Res>
    implements _$ResendOtpParamsCopyWith<$Res> {
  __$ResendOtpParamsCopyWithImpl(this._self, this._then);

  final _ResendOtpParams _self;
  final $Res Function(_ResendOtpParams) _then;

/// Create a copy of ResendOtpParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_ResendOtpParams(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
