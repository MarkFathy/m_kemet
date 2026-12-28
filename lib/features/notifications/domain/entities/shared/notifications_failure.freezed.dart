// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsFailure()';
}


}

/// @nodoc
class $NotificationsFailureCopyWith<$Res>  {
$NotificationsFailureCopyWith(NotificationsFailure _, $Res Function(NotificationsFailure) __);
}


/// Adds pattern-matching-related methods to [NotificationsFailure].
extension NotificationsFailurePatterns on NotificationsFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkNotificationsFailure value)?  network,TResult Function( CancelledNotificationsFailure value)?  cancelled,TResult Function( NotFoundNotificationsFailure value)?  notFound,TResult Function( InvalidResponseNotificationsFailure value)?  invalidResponse,TResult Function( ServerNotificationsFailure value)?  server,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkNotificationsFailure() when network != null:
return network(_that);case CancelledNotificationsFailure() when cancelled != null:
return cancelled(_that);case NotFoundNotificationsFailure() when notFound != null:
return notFound(_that);case InvalidResponseNotificationsFailure() when invalidResponse != null:
return invalidResponse(_that);case ServerNotificationsFailure() when server != null:
return server(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkNotificationsFailure value)  network,required TResult Function( CancelledNotificationsFailure value)  cancelled,required TResult Function( NotFoundNotificationsFailure value)  notFound,required TResult Function( InvalidResponseNotificationsFailure value)  invalidResponse,required TResult Function( ServerNotificationsFailure value)  server,}){
final _that = this;
switch (_that) {
case NetworkNotificationsFailure():
return network(_that);case CancelledNotificationsFailure():
return cancelled(_that);case NotFoundNotificationsFailure():
return notFound(_that);case InvalidResponseNotificationsFailure():
return invalidResponse(_that);case ServerNotificationsFailure():
return server(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkNotificationsFailure value)?  network,TResult? Function( CancelledNotificationsFailure value)?  cancelled,TResult? Function( NotFoundNotificationsFailure value)?  notFound,TResult? Function( InvalidResponseNotificationsFailure value)?  invalidResponse,TResult? Function( ServerNotificationsFailure value)?  server,}){
final _that = this;
switch (_that) {
case NetworkNotificationsFailure() when network != null:
return network(_that);case CancelledNotificationsFailure() when cancelled != null:
return cancelled(_that);case NotFoundNotificationsFailure() when notFound != null:
return notFound(_that);case InvalidResponseNotificationsFailure() when invalidResponse != null:
return invalidResponse(_that);case ServerNotificationsFailure() when server != null:
return server(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  network,TResult Function()?  cancelled,TResult Function()?  notFound,TResult Function()?  invalidResponse,TResult Function( int? statusCode,  String? backendMessage)?  server,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NetworkNotificationsFailure() when network != null:
return network();case CancelledNotificationsFailure() when cancelled != null:
return cancelled();case NotFoundNotificationsFailure() when notFound != null:
return notFound();case InvalidResponseNotificationsFailure() when invalidResponse != null:
return invalidResponse();case ServerNotificationsFailure() when server != null:
return server(_that.statusCode,_that.backendMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  network,required TResult Function()  cancelled,required TResult Function()  notFound,required TResult Function()  invalidResponse,required TResult Function( int? statusCode,  String? backendMessage)  server,}) {final _that = this;
switch (_that) {
case NetworkNotificationsFailure():
return network();case CancelledNotificationsFailure():
return cancelled();case NotFoundNotificationsFailure():
return notFound();case InvalidResponseNotificationsFailure():
return invalidResponse();case ServerNotificationsFailure():
return server(_that.statusCode,_that.backendMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  network,TResult? Function()?  cancelled,TResult? Function()?  notFound,TResult? Function()?  invalidResponse,TResult? Function( int? statusCode,  String? backendMessage)?  server,}) {final _that = this;
switch (_that) {
case NetworkNotificationsFailure() when network != null:
return network();case CancelledNotificationsFailure() when cancelled != null:
return cancelled();case NotFoundNotificationsFailure() when notFound != null:
return notFound();case InvalidResponseNotificationsFailure() when invalidResponse != null:
return invalidResponse();case ServerNotificationsFailure() when server != null:
return server(_that.statusCode,_that.backendMessage);case _:
  return null;

}
}

}

/// @nodoc


class NetworkNotificationsFailure implements NotificationsFailure {
  const NetworkNotificationsFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkNotificationsFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsFailure.network()';
}


}




/// @nodoc


class CancelledNotificationsFailure implements NotificationsFailure {
  const CancelledNotificationsFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelledNotificationsFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsFailure.cancelled()';
}


}




/// @nodoc


class NotFoundNotificationsFailure implements NotificationsFailure {
  const NotFoundNotificationsFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotFoundNotificationsFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsFailure.notFound()';
}


}




/// @nodoc


class InvalidResponseNotificationsFailure implements NotificationsFailure {
  const InvalidResponseNotificationsFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidResponseNotificationsFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationsFailure.invalidResponse()';
}


}




/// @nodoc


class ServerNotificationsFailure implements NotificationsFailure {
  const ServerNotificationsFailure({this.statusCode, this.backendMessage});
  

 final  int? statusCode;
 final  String? backendMessage;

/// Create a copy of NotificationsFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerNotificationsFailureCopyWith<ServerNotificationsFailure> get copyWith => _$ServerNotificationsFailureCopyWithImpl<ServerNotificationsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerNotificationsFailure&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.backendMessage, backendMessage) || other.backendMessage == backendMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,statusCode,backendMessage);
}

@override
String toString() {
    return 'NotificationsFailure.server(statusCode: $statusCode, backendMessage: $backendMessage)';
}


}

/// @nodoc
abstract mixin class $ServerNotificationsFailureCopyWith<$Res> implements $NotificationsFailureCopyWith<$Res> {
  factory $ServerNotificationsFailureCopyWith(ServerNotificationsFailure value, $Res Function(ServerNotificationsFailure) _then) = _$ServerNotificationsFailureCopyWithImpl;
@useResult
$Res call({
 int? statusCode, String? backendMessage
});




}
/// @nodoc
class _$ServerNotificationsFailureCopyWithImpl<$Res>
    implements $ServerNotificationsFailureCopyWith<$Res> {
  _$ServerNotificationsFailureCopyWithImpl(this._self, this._then);

  final ServerNotificationsFailure _self;
  final $Res Function(ServerNotificationsFailure) _then;

/// Create a copy of NotificationsFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? statusCode = freezed,Object? backendMessage = freezed,}) {
  return _then(ServerNotificationsFailure(
statusCode: freezed == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int?,backendMessage: freezed == backendMessage ? _self.backendMessage : backendMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
