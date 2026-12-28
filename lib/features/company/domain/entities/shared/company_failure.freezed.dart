// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyFailure()';
}


}

/// @nodoc
class $CompanyFailureCopyWith<$Res>  {
$CompanyFailureCopyWith(CompanyFailure _, $Res Function(CompanyFailure) __);
}


/// Adds pattern-matching-related methods to [CompanyFailure].
extension CompanyFailurePatterns on CompanyFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkCompanyFailure value)?  network,TResult Function( CancelledCompanyFailure value)?  cancelled,TResult Function( NotFoundCompanyFailure value)?  notFound,TResult Function( ConflictCompanyFailure value)?  conflict,TResult Function( InvalidResponseCompanyFailure value)?  invalidResponse,TResult Function( ServerCompanyFailure value)?  server,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkCompanyFailure() when network != null:
return network(_that);case CancelledCompanyFailure() when cancelled != null:
return cancelled(_that);case NotFoundCompanyFailure() when notFound != null:
return notFound(_that);case ConflictCompanyFailure() when conflict != null:
return conflict(_that);case InvalidResponseCompanyFailure() when invalidResponse != null:
return invalidResponse(_that);case ServerCompanyFailure() when server != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkCompanyFailure value)  network,required TResult Function( CancelledCompanyFailure value)  cancelled,required TResult Function( NotFoundCompanyFailure value)  notFound,required TResult Function( ConflictCompanyFailure value)  conflict,required TResult Function( InvalidResponseCompanyFailure value)  invalidResponse,required TResult Function( ServerCompanyFailure value)  server,}){
final _that = this;
switch (_that) {
case NetworkCompanyFailure():
return network(_that);case CancelledCompanyFailure():
return cancelled(_that);case NotFoundCompanyFailure():
return notFound(_that);case ConflictCompanyFailure():
return conflict(_that);case InvalidResponseCompanyFailure():
return invalidResponse(_that);case ServerCompanyFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkCompanyFailure value)?  network,TResult? Function( CancelledCompanyFailure value)?  cancelled,TResult? Function( NotFoundCompanyFailure value)?  notFound,TResult? Function( ConflictCompanyFailure value)?  conflict,TResult? Function( InvalidResponseCompanyFailure value)?  invalidResponse,TResult? Function( ServerCompanyFailure value)?  server,}){
final _that = this;
switch (_that) {
case NetworkCompanyFailure() when network != null:
return network(_that);case CancelledCompanyFailure() when cancelled != null:
return cancelled(_that);case NotFoundCompanyFailure() when notFound != null:
return notFound(_that);case ConflictCompanyFailure() when conflict != null:
return conflict(_that);case InvalidResponseCompanyFailure() when invalidResponse != null:
return invalidResponse(_that);case ServerCompanyFailure() when server != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  network,TResult Function()?  cancelled,TResult Function()?  notFound,TResult Function( String? backendMessage)?  conflict,TResult Function()?  invalidResponse,TResult Function( int? statusCode,  String? backendMessage)?  server,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NetworkCompanyFailure() when network != null:
return network();case CancelledCompanyFailure() when cancelled != null:
return cancelled();case NotFoundCompanyFailure() when notFound != null:
return notFound();case ConflictCompanyFailure() when conflict != null:
return conflict(_that.backendMessage);case InvalidResponseCompanyFailure() when invalidResponse != null:
return invalidResponse();case ServerCompanyFailure() when server != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  network,required TResult Function()  cancelled,required TResult Function()  notFound,required TResult Function( String? backendMessage)  conflict,required TResult Function()  invalidResponse,required TResult Function( int? statusCode,  String? backendMessage)  server,}) {final _that = this;
switch (_that) {
case NetworkCompanyFailure():
return network();case CancelledCompanyFailure():
return cancelled();case NotFoundCompanyFailure():
return notFound();case ConflictCompanyFailure():
return conflict(_that.backendMessage);case InvalidResponseCompanyFailure():
return invalidResponse();case ServerCompanyFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  network,TResult? Function()?  cancelled,TResult? Function()?  notFound,TResult? Function( String? backendMessage)?  conflict,TResult? Function()?  invalidResponse,TResult? Function( int? statusCode,  String? backendMessage)?  server,}) {final _that = this;
switch (_that) {
case NetworkCompanyFailure() when network != null:
return network();case CancelledCompanyFailure() when cancelled != null:
return cancelled();case NotFoundCompanyFailure() when notFound != null:
return notFound();case ConflictCompanyFailure() when conflict != null:
return conflict(_that.backendMessage);case InvalidResponseCompanyFailure() when invalidResponse != null:
return invalidResponse();case ServerCompanyFailure() when server != null:
return server(_that.statusCode,_that.backendMessage);case _:
  return null;

}
}

}

/// @nodoc


class NetworkCompanyFailure implements CompanyFailure {
  const NetworkCompanyFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkCompanyFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyFailure.network()';
}


}




/// @nodoc


class CancelledCompanyFailure implements CompanyFailure {
  const CancelledCompanyFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelledCompanyFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyFailure.cancelled()';
}


}




/// @nodoc


class NotFoundCompanyFailure implements CompanyFailure {
  const NotFoundCompanyFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotFoundCompanyFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyFailure.notFound()';
}


}




/// @nodoc


class ConflictCompanyFailure implements CompanyFailure {
  const ConflictCompanyFailure({this.backendMessage});
  

 final  String? backendMessage;

/// Create a copy of CompanyFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConflictCompanyFailureCopyWith<ConflictCompanyFailure> get copyWith => _$ConflictCompanyFailureCopyWithImpl<ConflictCompanyFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConflictCompanyFailure&&(identical(other.backendMessage, backendMessage) || other.backendMessage == backendMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,backendMessage);
}

@override
String toString() {
    return 'CompanyFailure.conflict(backendMessage: $backendMessage)';
}


}

/// @nodoc
abstract mixin class $ConflictCompanyFailureCopyWith<$Res> implements $CompanyFailureCopyWith<$Res> {
  factory $ConflictCompanyFailureCopyWith(ConflictCompanyFailure value, $Res Function(ConflictCompanyFailure) _then) = _$ConflictCompanyFailureCopyWithImpl;
@useResult
$Res call({
 String? backendMessage
});




}
/// @nodoc
class _$ConflictCompanyFailureCopyWithImpl<$Res>
    implements $ConflictCompanyFailureCopyWith<$Res> {
  _$ConflictCompanyFailureCopyWithImpl(this._self, this._then);

  final ConflictCompanyFailure _self;
  final $Res Function(ConflictCompanyFailure) _then;

/// Create a copy of CompanyFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? backendMessage = freezed,}) {
  return _then(ConflictCompanyFailure(
backendMessage: freezed == backendMessage ? _self.backendMessage : backendMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class InvalidResponseCompanyFailure implements CompanyFailure {
  const InvalidResponseCompanyFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidResponseCompanyFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyFailure.invalidResponse()';
}


}




/// @nodoc


class ServerCompanyFailure implements CompanyFailure {
  const ServerCompanyFailure({this.statusCode, this.backendMessage});
  

 final  int? statusCode;
 final  String? backendMessage;

/// Create a copy of CompanyFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerCompanyFailureCopyWith<ServerCompanyFailure> get copyWith => _$ServerCompanyFailureCopyWithImpl<ServerCompanyFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerCompanyFailure&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.backendMessage, backendMessage) || other.backendMessage == backendMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,statusCode,backendMessage);
}

@override
String toString() {
    return 'CompanyFailure.server(statusCode: $statusCode, backendMessage: $backendMessage)';
}


}

/// @nodoc
abstract mixin class $ServerCompanyFailureCopyWith<$Res> implements $CompanyFailureCopyWith<$Res> {
  factory $ServerCompanyFailureCopyWith(ServerCompanyFailure value, $Res Function(ServerCompanyFailure) _then) = _$ServerCompanyFailureCopyWithImpl;
@useResult
$Res call({
 int? statusCode, String? backendMessage
});




}
/// @nodoc
class _$ServerCompanyFailureCopyWithImpl<$Res>
    implements $ServerCompanyFailureCopyWith<$Res> {
  _$ServerCompanyFailureCopyWithImpl(this._self, this._then);

  final ServerCompanyFailure _self;
  final $Res Function(ServerCompanyFailure) _then;

/// Create a copy of CompanyFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? statusCode = freezed,Object? backendMessage = freezed,}) {
  return _then(ServerCompanyFailure(
statusCode: freezed == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int?,backendMessage: freezed == backendMessage ? _self.backendMessage : backendMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
