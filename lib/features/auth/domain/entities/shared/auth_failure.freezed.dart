// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure()';
}


}

/// @nodoc
class $AuthFailureCopyWith<$Res>  {
$AuthFailureCopyWith(AuthFailure _, $Res Function(AuthFailure) __);
}


/// Adds pattern-matching-related methods to [AuthFailure].
extension AuthFailurePatterns on AuthFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ServerAuthFailure value)?  server,TResult Function( RoleMismatchAuthFailure value)?  roleMismatch,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ServerAuthFailure() when server != null:
return server(_that);case RoleMismatchAuthFailure() when roleMismatch != null:
return roleMismatch(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ServerAuthFailure value)  server,required TResult Function( RoleMismatchAuthFailure value)  roleMismatch,}){
final _that = this;
switch (_that) {
case ServerAuthFailure():
return server(_that);case RoleMismatchAuthFailure():
return roleMismatch(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ServerAuthFailure value)?  server,TResult? Function( RoleMismatchAuthFailure value)?  roleMismatch,}){
final _that = this;
switch (_that) {
case ServerAuthFailure() when server != null:
return server(_that);case RoleMismatchAuthFailure() when roleMismatch != null:
return roleMismatch(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? statusCode,  String? backendMessage)?  server,TResult Function( UserType expectedUserType)?  roleMismatch,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ServerAuthFailure() when server != null:
return server(_that.statusCode,_that.backendMessage);case RoleMismatchAuthFailure() when roleMismatch != null:
return roleMismatch(_that.expectedUserType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? statusCode,  String? backendMessage)  server,required TResult Function( UserType expectedUserType)  roleMismatch,}) {final _that = this;
switch (_that) {
case ServerAuthFailure():
return server(_that.statusCode,_that.backendMessage);case RoleMismatchAuthFailure():
return roleMismatch(_that.expectedUserType);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? statusCode,  String? backendMessage)?  server,TResult? Function( UserType expectedUserType)?  roleMismatch,}) {final _that = this;
switch (_that) {
case ServerAuthFailure() when server != null:
return server(_that.statusCode,_that.backendMessage);case RoleMismatchAuthFailure() when roleMismatch != null:
return roleMismatch(_that.expectedUserType);case _:
  return null;

}
}

}

/// @nodoc


class ServerAuthFailure implements AuthFailure {
  const ServerAuthFailure({this.statusCode, this.backendMessage});
  

 final  int? statusCode;
 final  String? backendMessage;

/// Create a copy of AuthFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerAuthFailureCopyWith<ServerAuthFailure> get copyWith => _$ServerAuthFailureCopyWithImpl<ServerAuthFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerAuthFailure&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.backendMessage, backendMessage) || other.backendMessage == backendMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,statusCode,backendMessage);
}

@override
String toString() {
    return 'AuthFailure.server(statusCode: $statusCode, backendMessage: $backendMessage)';
}


}

/// @nodoc
abstract mixin class $ServerAuthFailureCopyWith<$Res> implements $AuthFailureCopyWith<$Res> {
  factory $ServerAuthFailureCopyWith(ServerAuthFailure value, $Res Function(ServerAuthFailure) _then) = _$ServerAuthFailureCopyWithImpl;
@useResult
$Res call({
 int? statusCode, String? backendMessage
});




}
/// @nodoc
class _$ServerAuthFailureCopyWithImpl<$Res>
    implements $ServerAuthFailureCopyWith<$Res> {
  _$ServerAuthFailureCopyWithImpl(this._self, this._then);

  final ServerAuthFailure _self;
  final $Res Function(ServerAuthFailure) _then;

/// Create a copy of AuthFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? statusCode = freezed,Object? backendMessage = freezed,}) {
  return _then(ServerAuthFailure(
statusCode: freezed == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int?,backendMessage: freezed == backendMessage ? _self.backendMessage : backendMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class RoleMismatchAuthFailure implements AuthFailure {
  const RoleMismatchAuthFailure(this.expectedUserType);
  

 final  UserType expectedUserType;

/// Create a copy of AuthFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoleMismatchAuthFailureCopyWith<RoleMismatchAuthFailure> get copyWith => _$RoleMismatchAuthFailureCopyWithImpl<RoleMismatchAuthFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RoleMismatchAuthFailure&&(identical(other.expectedUserType, expectedUserType) || other.expectedUserType == expectedUserType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,expectedUserType);
}

@override
String toString() {
    return 'AuthFailure.roleMismatch(expectedUserType: $expectedUserType)';
}


}

/// @nodoc
abstract mixin class $RoleMismatchAuthFailureCopyWith<$Res> implements $AuthFailureCopyWith<$Res> {
  factory $RoleMismatchAuthFailureCopyWith(RoleMismatchAuthFailure value, $Res Function(RoleMismatchAuthFailure) _then) = _$RoleMismatchAuthFailureCopyWithImpl;
@useResult
$Res call({
 UserType expectedUserType
});




}
/// @nodoc
class _$RoleMismatchAuthFailureCopyWithImpl<$Res>
    implements $RoleMismatchAuthFailureCopyWith<$Res> {
  _$RoleMismatchAuthFailureCopyWithImpl(this._self, this._then);

  final RoleMismatchAuthFailure _self;
  final $Res Function(RoleMismatchAuthFailure) _then;

/// Create a copy of AuthFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? expectedUserType = null,}) {
  return _then(RoleMismatchAuthFailure(
null == expectedUserType ? _self.expectedUserType : expectedUserType // ignore: cast_nullable_to_non_nullable
as UserType,
  ));
}


}

// dart format on
