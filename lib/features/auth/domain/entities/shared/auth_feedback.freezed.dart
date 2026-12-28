// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_feedback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthFeedback {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFeedback()';
}


}

/// @nodoc
class $AuthFeedbackCopyWith<$Res>  {
$AuthFeedbackCopyWith(AuthFeedback _, $Res Function(AuthFeedback) __);
}


/// Adds pattern-matching-related methods to [AuthFeedback].
extension AuthFeedbackPatterns on AuthFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MessageAuthFeedback value)?  message,TResult Function( OtpSentAuthFeedback value)?  otpSent,TResult Function( RegisteredAuthFeedback value)?  registered,TResult Function( LoggedInAuthFeedback value)?  loggedIn,TResult Function( OtpVerifiedAuthFeedback value)?  otpVerified,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MessageAuthFeedback() when message != null:
return message(_that);case OtpSentAuthFeedback() when otpSent != null:
return otpSent(_that);case RegisteredAuthFeedback() when registered != null:
return registered(_that);case LoggedInAuthFeedback() when loggedIn != null:
return loggedIn(_that);case OtpVerifiedAuthFeedback() when otpVerified != null:
return otpVerified(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MessageAuthFeedback value)  message,required TResult Function( OtpSentAuthFeedback value)  otpSent,required TResult Function( RegisteredAuthFeedback value)  registered,required TResult Function( LoggedInAuthFeedback value)  loggedIn,required TResult Function( OtpVerifiedAuthFeedback value)  otpVerified,}){
final _that = this;
switch (_that) {
case MessageAuthFeedback():
return message(_that);case OtpSentAuthFeedback():
return otpSent(_that);case RegisteredAuthFeedback():
return registered(_that);case LoggedInAuthFeedback():
return loggedIn(_that);case OtpVerifiedAuthFeedback():
return otpVerified(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MessageAuthFeedback value)?  message,TResult? Function( OtpSentAuthFeedback value)?  otpSent,TResult? Function( RegisteredAuthFeedback value)?  registered,TResult? Function( LoggedInAuthFeedback value)?  loggedIn,TResult? Function( OtpVerifiedAuthFeedback value)?  otpVerified,}){
final _that = this;
switch (_that) {
case MessageAuthFeedback() when message != null:
return message(_that);case OtpSentAuthFeedback() when otpSent != null:
return otpSent(_that);case RegisteredAuthFeedback() when registered != null:
return registered(_that);case LoggedInAuthFeedback() when loggedIn != null:
return loggedIn(_that);case OtpVerifiedAuthFeedback() when otpVerified != null:
return otpVerified(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String text)?  message,TResult Function()?  otpSent,TResult Function()?  registered,TResult Function()?  loggedIn,TResult Function()?  otpVerified,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MessageAuthFeedback() when message != null:
return message(_that.text);case OtpSentAuthFeedback() when otpSent != null:
return otpSent();case RegisteredAuthFeedback() when registered != null:
return registered();case LoggedInAuthFeedback() when loggedIn != null:
return loggedIn();case OtpVerifiedAuthFeedback() when otpVerified != null:
return otpVerified();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String text)  message,required TResult Function()  otpSent,required TResult Function()  registered,required TResult Function()  loggedIn,required TResult Function()  otpVerified,}) {final _that = this;
switch (_that) {
case MessageAuthFeedback():
return message(_that.text);case OtpSentAuthFeedback():
return otpSent();case RegisteredAuthFeedback():
return registered();case LoggedInAuthFeedback():
return loggedIn();case OtpVerifiedAuthFeedback():
return otpVerified();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String text)?  message,TResult? Function()?  otpSent,TResult? Function()?  registered,TResult? Function()?  loggedIn,TResult? Function()?  otpVerified,}) {final _that = this;
switch (_that) {
case MessageAuthFeedback() when message != null:
return message(_that.text);case OtpSentAuthFeedback() when otpSent != null:
return otpSent();case RegisteredAuthFeedback() when registered != null:
return registered();case LoggedInAuthFeedback() when loggedIn != null:
return loggedIn();case OtpVerifiedAuthFeedback() when otpVerified != null:
return otpVerified();case _:
  return null;

}
}

}

/// @nodoc


class MessageAuthFeedback implements AuthFeedback {
  const MessageAuthFeedback(this.text);
  

 final  String text;

/// Create a copy of AuthFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageAuthFeedbackCopyWith<MessageAuthFeedback> get copyWith => _$MessageAuthFeedbackCopyWithImpl<MessageAuthFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageAuthFeedback&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'AuthFeedback.message(text: $text)';
}


}

/// @nodoc
abstract mixin class $MessageAuthFeedbackCopyWith<$Res> implements $AuthFeedbackCopyWith<$Res> {
  factory $MessageAuthFeedbackCopyWith(MessageAuthFeedback value, $Res Function(MessageAuthFeedback) _then) = _$MessageAuthFeedbackCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$MessageAuthFeedbackCopyWithImpl<$Res>
    implements $MessageAuthFeedbackCopyWith<$Res> {
  _$MessageAuthFeedbackCopyWithImpl(this._self, this._then);

  final MessageAuthFeedback _self;
  final $Res Function(MessageAuthFeedback) _then;

/// Create a copy of AuthFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(MessageAuthFeedback(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OtpSentAuthFeedback implements AuthFeedback {
  const OtpSentAuthFeedback();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpSentAuthFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFeedback.otpSent()';
}


}




/// @nodoc


class RegisteredAuthFeedback implements AuthFeedback {
  const RegisteredAuthFeedback();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisteredAuthFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFeedback.registered()';
}


}




/// @nodoc


class LoggedInAuthFeedback implements AuthFeedback {
  const LoggedInAuthFeedback();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoggedInAuthFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFeedback.loggedIn()';
}


}




/// @nodoc


class OtpVerifiedAuthFeedback implements AuthFeedback {
  const OtpVerifiedAuthFeedback();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpVerifiedAuthFeedback);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFeedback.otpVerified()';
}


}




// dart format on
