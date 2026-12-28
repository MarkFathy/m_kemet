// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_request_result_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContactRequestResultEntity {

 String? get message; String? get statusLabel;
/// Create a copy of ContactRequestResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactRequestResultEntityCopyWith<ContactRequestResultEntity> get copyWith => _$ContactRequestResultEntityCopyWithImpl<ContactRequestResultEntity>(this as ContactRequestResultEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ContactRequestResultEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactRequestResultEntity&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel));
}


@override
int get hashCode {
  final _this = this as ContactRequestResultEntity;
  return Object.hash(runtimeType,_this.message,_this.statusLabel);
}

@override
String toString() {
  final _this = this as ContactRequestResultEntity;
  return 'ContactRequestResultEntity(message: ${_this.message}, statusLabel: ${_this.statusLabel})';
}


}

/// @nodoc
abstract mixin class $ContactRequestResultEntityCopyWith<$Res>  {
  factory $ContactRequestResultEntityCopyWith(ContactRequestResultEntity value, $Res Function(ContactRequestResultEntity) _then) = _$ContactRequestResultEntityCopyWithImpl;
@useResult
$Res call({
 String? message, String? statusLabel
});




}
/// @nodoc
class _$ContactRequestResultEntityCopyWithImpl<$Res>
    implements $ContactRequestResultEntityCopyWith<$Res> {
  _$ContactRequestResultEntityCopyWithImpl(this._self, this._then);

  final ContactRequestResultEntity _self;
  final $Res Function(ContactRequestResultEntity) _then;

/// Create a copy of ContactRequestResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = freezed,Object? statusLabel = freezed,}) {
  return _then(ContactRequestResultEntity(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,statusLabel: freezed == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactRequestResultEntity].
extension ContactRequestResultEntityPatterns on ContactRequestResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactRequestResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactRequestResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactRequestResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _ContactRequestResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactRequestResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ContactRequestResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? message,  String? statusLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactRequestResultEntity() when $default != null:
return $default(_that.message,_that.statusLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? message,  String? statusLabel)  $default,) {final _that = this;
switch (_that) {
case _ContactRequestResultEntity():
return $default(_that.message,_that.statusLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? message,  String? statusLabel)?  $default,) {final _that = this;
switch (_that) {
case _ContactRequestResultEntity() when $default != null:
return $default(_that.message,_that.statusLabel);case _:
  return null;

}
}

}

/// @nodoc


class _ContactRequestResultEntity implements ContactRequestResultEntity {
  const _ContactRequestResultEntity({this.message, this.statusLabel});
  

@override final  String? message;
@override final  String? statusLabel;

/// Create a copy of ContactRequestResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactRequestResultEntityCopyWith<_ContactRequestResultEntity> get copyWith => __$ContactRequestResultEntityCopyWithImpl<_ContactRequestResultEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactRequestResultEntity&&(identical(other.message, message) || other.message == message)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,statusLabel);
}

@override
String toString() {
    return 'ContactRequestResultEntity(message: $message, statusLabel: $statusLabel)';
}


}

/// @nodoc
abstract mixin class _$ContactRequestResultEntityCopyWith<$Res> implements $ContactRequestResultEntityCopyWith<$Res> {
  factory _$ContactRequestResultEntityCopyWith(_ContactRequestResultEntity value, $Res Function(_ContactRequestResultEntity) _then) = __$ContactRequestResultEntityCopyWithImpl;
@override @useResult
$Res call({
 String? message, String? statusLabel
});




}
/// @nodoc
class __$ContactRequestResultEntityCopyWithImpl<$Res>
    implements _$ContactRequestResultEntityCopyWith<$Res> {
  __$ContactRequestResultEntityCopyWithImpl(this._self, this._then);

  final _ContactRequestResultEntity _self;
  final $Res Function(_ContactRequestResultEntity) _then;

/// Create a copy of ContactRequestResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = freezed,Object? statusLabel = freezed,}) {
  return _then(_ContactRequestResultEntity(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,statusLabel: freezed == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
