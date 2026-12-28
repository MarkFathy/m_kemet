// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmarks_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookmarksFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarksFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookmarksFailure()';
}


}

/// @nodoc
class $BookmarksFailureCopyWith<$Res>  {
$BookmarksFailureCopyWith(BookmarksFailure _, $Res Function(BookmarksFailure) __);
}


/// Adds pattern-matching-related methods to [BookmarksFailure].
extension BookmarksFailurePatterns on BookmarksFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkBookmarksFailure value)?  network,TResult Function( CancelledBookmarksFailure value)?  cancelled,TResult Function( NotFoundBookmarksFailure value)?  notFound,TResult Function( InvalidResponseBookmarksFailure value)?  invalidResponse,TResult Function( ServerBookmarksFailure value)?  server,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkBookmarksFailure() when network != null:
return network(_that);case CancelledBookmarksFailure() when cancelled != null:
return cancelled(_that);case NotFoundBookmarksFailure() when notFound != null:
return notFound(_that);case InvalidResponseBookmarksFailure() when invalidResponse != null:
return invalidResponse(_that);case ServerBookmarksFailure() when server != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkBookmarksFailure value)  network,required TResult Function( CancelledBookmarksFailure value)  cancelled,required TResult Function( NotFoundBookmarksFailure value)  notFound,required TResult Function( InvalidResponseBookmarksFailure value)  invalidResponse,required TResult Function( ServerBookmarksFailure value)  server,}){
final _that = this;
switch (_that) {
case NetworkBookmarksFailure():
return network(_that);case CancelledBookmarksFailure():
return cancelled(_that);case NotFoundBookmarksFailure():
return notFound(_that);case InvalidResponseBookmarksFailure():
return invalidResponse(_that);case ServerBookmarksFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkBookmarksFailure value)?  network,TResult? Function( CancelledBookmarksFailure value)?  cancelled,TResult? Function( NotFoundBookmarksFailure value)?  notFound,TResult? Function( InvalidResponseBookmarksFailure value)?  invalidResponse,TResult? Function( ServerBookmarksFailure value)?  server,}){
final _that = this;
switch (_that) {
case NetworkBookmarksFailure() when network != null:
return network(_that);case CancelledBookmarksFailure() when cancelled != null:
return cancelled(_that);case NotFoundBookmarksFailure() when notFound != null:
return notFound(_that);case InvalidResponseBookmarksFailure() when invalidResponse != null:
return invalidResponse(_that);case ServerBookmarksFailure() when server != null:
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
case NetworkBookmarksFailure() when network != null:
return network();case CancelledBookmarksFailure() when cancelled != null:
return cancelled();case NotFoundBookmarksFailure() when notFound != null:
return notFound();case InvalidResponseBookmarksFailure() when invalidResponse != null:
return invalidResponse();case ServerBookmarksFailure() when server != null:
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
case NetworkBookmarksFailure():
return network();case CancelledBookmarksFailure():
return cancelled();case NotFoundBookmarksFailure():
return notFound();case InvalidResponseBookmarksFailure():
return invalidResponse();case ServerBookmarksFailure():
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
case NetworkBookmarksFailure() when network != null:
return network();case CancelledBookmarksFailure() when cancelled != null:
return cancelled();case NotFoundBookmarksFailure() when notFound != null:
return notFound();case InvalidResponseBookmarksFailure() when invalidResponse != null:
return invalidResponse();case ServerBookmarksFailure() when server != null:
return server(_that.statusCode,_that.backendMessage);case _:
  return null;

}
}

}

/// @nodoc


class NetworkBookmarksFailure implements BookmarksFailure {
  const NetworkBookmarksFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkBookmarksFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookmarksFailure.network()';
}


}




/// @nodoc


class CancelledBookmarksFailure implements BookmarksFailure {
  const CancelledBookmarksFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelledBookmarksFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookmarksFailure.cancelled()';
}


}




/// @nodoc


class NotFoundBookmarksFailure implements BookmarksFailure {
  const NotFoundBookmarksFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotFoundBookmarksFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookmarksFailure.notFound()';
}


}




/// @nodoc


class InvalidResponseBookmarksFailure implements BookmarksFailure {
  const InvalidResponseBookmarksFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidResponseBookmarksFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookmarksFailure.invalidResponse()';
}


}




/// @nodoc


class ServerBookmarksFailure implements BookmarksFailure {
  const ServerBookmarksFailure({this.statusCode, this.backendMessage});
  

 final  int? statusCode;
 final  String? backendMessage;

/// Create a copy of BookmarksFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerBookmarksFailureCopyWith<ServerBookmarksFailure> get copyWith => _$ServerBookmarksFailureCopyWithImpl<ServerBookmarksFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerBookmarksFailure&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.backendMessage, backendMessage) || other.backendMessage == backendMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,statusCode,backendMessage);
}

@override
String toString() {
    return 'BookmarksFailure.server(statusCode: $statusCode, backendMessage: $backendMessage)';
}


}

/// @nodoc
abstract mixin class $ServerBookmarksFailureCopyWith<$Res> implements $BookmarksFailureCopyWith<$Res> {
  factory $ServerBookmarksFailureCopyWith(ServerBookmarksFailure value, $Res Function(ServerBookmarksFailure) _then) = _$ServerBookmarksFailureCopyWithImpl;
@useResult
$Res call({
 int? statusCode, String? backendMessage
});




}
/// @nodoc
class _$ServerBookmarksFailureCopyWithImpl<$Res>
    implements $ServerBookmarksFailureCopyWith<$Res> {
  _$ServerBookmarksFailureCopyWithImpl(this._self, this._then);

  final ServerBookmarksFailure _self;
  final $Res Function(ServerBookmarksFailure) _then;

/// Create a copy of BookmarksFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? statusCode = freezed,Object? backendMessage = freezed,}) {
  return _then(ServerBookmarksFailure(
statusCode: freezed == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int?,backendMessage: freezed == backendMessage ? _self.backendMessage : backendMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
