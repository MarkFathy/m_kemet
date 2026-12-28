// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_type_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserTypeFailure {

 String? get message;
/// Create a copy of UserTypeFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserTypeFailureCopyWith<UserTypeFailure> get copyWith => _$UserTypeFailureCopyWithImpl<UserTypeFailure>(this as UserTypeFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserTypeFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserTypeFailure&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as UserTypeFailure;
  return Object.hash(runtimeType,_this.message);
}

@override
String toString() {
  final _this = this as UserTypeFailure;
  return 'UserTypeFailure(message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $UserTypeFailureCopyWith<$Res>  {
  factory $UserTypeFailureCopyWith(UserTypeFailure value, $Res Function(UserTypeFailure) _then) = _$UserTypeFailureCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$UserTypeFailureCopyWithImpl<$Res>
    implements $UserTypeFailureCopyWith<$Res> {
  _$UserTypeFailureCopyWithImpl(this._self, this._then);

  final UserTypeFailure _self;
  final $Res Function(UserTypeFailure) _then;

/// Create a copy of UserTypeFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,}) {
  return _then(UserTypeFailure.storage(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserTypeFailure].
extension UserTypeFailurePatterns on UserTypeFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StorageUserTypeFailure value)?  storage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StorageUserTypeFailure() when storage != null:
return storage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StorageUserTypeFailure value)  storage,}){
final _that = this;
switch (_that) {
case StorageUserTypeFailure():
return storage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StorageUserTypeFailure value)?  storage,}){
final _that = this;
switch (_that) {
case StorageUserTypeFailure() when storage != null:
return storage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? message)?  storage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StorageUserTypeFailure() when storage != null:
return storage(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? message)  storage,}) {final _that = this;
switch (_that) {
case StorageUserTypeFailure():
return storage(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? message)?  storage,}) {final _that = this;
switch (_that) {
case StorageUserTypeFailure() when storage != null:
return storage(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class StorageUserTypeFailure implements UserTypeFailure {
  const StorageUserTypeFailure({this.message});
  

@override final  String? message;

/// Create a copy of UserTypeFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StorageUserTypeFailureCopyWith<StorageUserTypeFailure> get copyWith => _$StorageUserTypeFailureCopyWithImpl<StorageUserTypeFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StorageUserTypeFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'UserTypeFailure.storage(message: $message)';
}


}

/// @nodoc
abstract mixin class $StorageUserTypeFailureCopyWith<$Res> implements $UserTypeFailureCopyWith<$Res> {
  factory $StorageUserTypeFailureCopyWith(StorageUserTypeFailure value, $Res Function(StorageUserTypeFailure) _then) = _$StorageUserTypeFailureCopyWithImpl;
@override @useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$StorageUserTypeFailureCopyWithImpl<$Res>
    implements $StorageUserTypeFailureCopyWith<$Res> {
  _$StorageUserTypeFailureCopyWithImpl(this._self, this._then);

  final StorageUserTypeFailure _self;
  final $Res Function(StorageUserTypeFailure) _then;

/// Create a copy of UserTypeFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(StorageUserTypeFailure(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
