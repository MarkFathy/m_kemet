// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_search_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateSearchFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateSearchFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateSearchFailure()';
}


}

/// @nodoc
class $CandidateSearchFailureCopyWith<$Res>  {
$CandidateSearchFailureCopyWith(CandidateSearchFailure _, $Res Function(CandidateSearchFailure) __);
}


/// Adds pattern-matching-related methods to [CandidateSearchFailure].
extension CandidateSearchFailurePatterns on CandidateSearchFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkCandidateSearchFailure value)?  network,TResult Function( CancelledCandidateSearchFailure value)?  cancelled,TResult Function( NotFoundCandidateSearchFailure value)?  notFound,TResult Function( InvalidResponseCandidateSearchFailure value)?  invalidResponse,TResult Function( ServerCandidateSearchFailure value)?  server,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkCandidateSearchFailure() when network != null:
return network(_that);case CancelledCandidateSearchFailure() when cancelled != null:
return cancelled(_that);case NotFoundCandidateSearchFailure() when notFound != null:
return notFound(_that);case InvalidResponseCandidateSearchFailure() when invalidResponse != null:
return invalidResponse(_that);case ServerCandidateSearchFailure() when server != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkCandidateSearchFailure value)  network,required TResult Function( CancelledCandidateSearchFailure value)  cancelled,required TResult Function( NotFoundCandidateSearchFailure value)  notFound,required TResult Function( InvalidResponseCandidateSearchFailure value)  invalidResponse,required TResult Function( ServerCandidateSearchFailure value)  server,}){
final _that = this;
switch (_that) {
case NetworkCandidateSearchFailure():
return network(_that);case CancelledCandidateSearchFailure():
return cancelled(_that);case NotFoundCandidateSearchFailure():
return notFound(_that);case InvalidResponseCandidateSearchFailure():
return invalidResponse(_that);case ServerCandidateSearchFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkCandidateSearchFailure value)?  network,TResult? Function( CancelledCandidateSearchFailure value)?  cancelled,TResult? Function( NotFoundCandidateSearchFailure value)?  notFound,TResult? Function( InvalidResponseCandidateSearchFailure value)?  invalidResponse,TResult? Function( ServerCandidateSearchFailure value)?  server,}){
final _that = this;
switch (_that) {
case NetworkCandidateSearchFailure() when network != null:
return network(_that);case CancelledCandidateSearchFailure() when cancelled != null:
return cancelled(_that);case NotFoundCandidateSearchFailure() when notFound != null:
return notFound(_that);case InvalidResponseCandidateSearchFailure() when invalidResponse != null:
return invalidResponse(_that);case ServerCandidateSearchFailure() when server != null:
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
case NetworkCandidateSearchFailure() when network != null:
return network();case CancelledCandidateSearchFailure() when cancelled != null:
return cancelled();case NotFoundCandidateSearchFailure() when notFound != null:
return notFound();case InvalidResponseCandidateSearchFailure() when invalidResponse != null:
return invalidResponse();case ServerCandidateSearchFailure() when server != null:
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
case NetworkCandidateSearchFailure():
return network();case CancelledCandidateSearchFailure():
return cancelled();case NotFoundCandidateSearchFailure():
return notFound();case InvalidResponseCandidateSearchFailure():
return invalidResponse();case ServerCandidateSearchFailure():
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
case NetworkCandidateSearchFailure() when network != null:
return network();case CancelledCandidateSearchFailure() when cancelled != null:
return cancelled();case NotFoundCandidateSearchFailure() when notFound != null:
return notFound();case InvalidResponseCandidateSearchFailure() when invalidResponse != null:
return invalidResponse();case ServerCandidateSearchFailure() when server != null:
return server(_that.statusCode,_that.backendMessage);case _:
  return null;

}
}

}

/// @nodoc


class NetworkCandidateSearchFailure implements CandidateSearchFailure {
  const NetworkCandidateSearchFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkCandidateSearchFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateSearchFailure.network()';
}


}




/// @nodoc


class CancelledCandidateSearchFailure implements CandidateSearchFailure {
  const CancelledCandidateSearchFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelledCandidateSearchFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateSearchFailure.cancelled()';
}


}




/// @nodoc


class NotFoundCandidateSearchFailure implements CandidateSearchFailure {
  const NotFoundCandidateSearchFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotFoundCandidateSearchFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateSearchFailure.notFound()';
}


}




/// @nodoc


class InvalidResponseCandidateSearchFailure implements CandidateSearchFailure {
  const InvalidResponseCandidateSearchFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidResponseCandidateSearchFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CandidateSearchFailure.invalidResponse()';
}


}




/// @nodoc


class ServerCandidateSearchFailure implements CandidateSearchFailure {
  const ServerCandidateSearchFailure({this.statusCode, this.backendMessage});
  

 final  int? statusCode;
 final  String? backendMessage;

/// Create a copy of CandidateSearchFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerCandidateSearchFailureCopyWith<ServerCandidateSearchFailure> get copyWith => _$ServerCandidateSearchFailureCopyWithImpl<ServerCandidateSearchFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerCandidateSearchFailure&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.backendMessage, backendMessage) || other.backendMessage == backendMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,statusCode,backendMessage);
}

@override
String toString() {
    return 'CandidateSearchFailure.server(statusCode: $statusCode, backendMessage: $backendMessage)';
}


}

/// @nodoc
abstract mixin class $ServerCandidateSearchFailureCopyWith<$Res> implements $CandidateSearchFailureCopyWith<$Res> {
  factory $ServerCandidateSearchFailureCopyWith(ServerCandidateSearchFailure value, $Res Function(ServerCandidateSearchFailure) _then) = _$ServerCandidateSearchFailureCopyWithImpl;
@useResult
$Res call({
 int? statusCode, String? backendMessage
});




}
/// @nodoc
class _$ServerCandidateSearchFailureCopyWithImpl<$Res>
    implements $ServerCandidateSearchFailureCopyWith<$Res> {
  _$ServerCandidateSearchFailureCopyWithImpl(this._self, this._then);

  final ServerCandidateSearchFailure _self;
  final $Res Function(ServerCandidateSearchFailure) _then;

/// Create a copy of CandidateSearchFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? statusCode = freezed,Object? backendMessage = freezed,}) {
  return _then(ServerCandidateSearchFailure(
statusCode: freezed == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int?,backendMessage: freezed == backendMessage ? _self.backendMessage : backendMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
