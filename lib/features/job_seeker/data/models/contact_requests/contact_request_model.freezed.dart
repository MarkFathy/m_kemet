// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContactRequestModel {

 int get id; int? get employerId; String? get employerName; String? get employerLogo; String? get message; String? get status; String? get statusLabel; String? get profession; String? get createdAt; String? get initiatedBy;
/// Create a copy of ContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactRequestModelCopyWith<ContactRequestModel> get copyWith => _$ContactRequestModelCopyWithImpl<ContactRequestModel>(this as ContactRequestModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ContactRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactRequestModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employerId, _this.employerId) || other.employerId == _this.employerId)&&(identical(other.employerName, _this.employerName) || other.employerName == _this.employerName)&&(identical(other.employerLogo, _this.employerLogo) || other.employerLogo == _this.employerLogo)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.profession, _this.profession) || other.profession == _this.profession)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.initiatedBy, _this.initiatedBy) || other.initiatedBy == _this.initiatedBy));
}


@override
int get hashCode {
  final _this = this as ContactRequestModel;
  return Object.hash(runtimeType,_this.id,_this.employerId,_this.employerName,_this.employerLogo,_this.message,_this.status,_this.statusLabel,_this.profession,_this.createdAt,_this.initiatedBy);
}

@override
String toString() {
  final _this = this as ContactRequestModel;
  return 'ContactRequestModel(id: ${_this.id}, employerId: ${_this.employerId}, employerName: ${_this.employerName}, employerLogo: ${_this.employerLogo}, message: ${_this.message}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, profession: ${_this.profession}, createdAt: ${_this.createdAt}, initiatedBy: ${_this.initiatedBy})';
}


}

/// @nodoc
abstract mixin class $ContactRequestModelCopyWith<$Res>  {
  factory $ContactRequestModelCopyWith(ContactRequestModel value, $Res Function(ContactRequestModel) _then) = _$ContactRequestModelCopyWithImpl;
@useResult
$Res call({
 int id, int? employerId, String? employerName, String? employerLogo, String? message, String? status, String? statusLabel, String? profession, String? createdAt, String? initiatedBy
});




}
/// @nodoc
class _$ContactRequestModelCopyWithImpl<$Res>
    implements $ContactRequestModelCopyWith<$Res> {
  _$ContactRequestModelCopyWithImpl(this._self, this._then);

  final ContactRequestModel _self;
  final $Res Function(ContactRequestModel) _then;

/// Create a copy of ContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employerId = freezed,Object? employerName = freezed,Object? employerLogo = freezed,Object? message = freezed,Object? status = freezed,Object? statusLabel = freezed,Object? profession = freezed,Object? createdAt = freezed,Object? initiatedBy = freezed,}) {
  return _then(ContactRequestModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,employerId: freezed == employerId ? _self.employerId : employerId // ignore: cast_nullable_to_non_nullable
as int?,employerName: freezed == employerName ? _self.employerName : employerName // ignore: cast_nullable_to_non_nullable
as String?,employerLogo: freezed == employerLogo ? _self.employerLogo : employerLogo // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusLabel: freezed == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String?,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,initiatedBy: freezed == initiatedBy ? _self.initiatedBy : initiatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactRequestModel].
extension ContactRequestModelPatterns on ContactRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _ContactRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _ContactRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? employerId,  String? employerName,  String? employerLogo,  String? message,  String? status,  String? statusLabel,  String? profession,  String? createdAt,  String? initiatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactRequestModel() when $default != null:
return $default(_that.id,_that.employerId,_that.employerName,_that.employerLogo,_that.message,_that.status,_that.statusLabel,_that.profession,_that.createdAt,_that.initiatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? employerId,  String? employerName,  String? employerLogo,  String? message,  String? status,  String? statusLabel,  String? profession,  String? createdAt,  String? initiatedBy)  $default,) {final _that = this;
switch (_that) {
case _ContactRequestModel():
return $default(_that.id,_that.employerId,_that.employerName,_that.employerLogo,_that.message,_that.status,_that.statusLabel,_that.profession,_that.createdAt,_that.initiatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? employerId,  String? employerName,  String? employerLogo,  String? message,  String? status,  String? statusLabel,  String? profession,  String? createdAt,  String? initiatedBy)?  $default,) {final _that = this;
switch (_that) {
case _ContactRequestModel() when $default != null:
return $default(_that.id,_that.employerId,_that.employerName,_that.employerLogo,_that.message,_that.status,_that.statusLabel,_that.profession,_that.createdAt,_that.initiatedBy);case _:
  return null;

}
}

}

/// @nodoc


class _ContactRequestModel extends ContactRequestModel {
  const _ContactRequestModel({required this.id, this.employerId, this.employerName, this.employerLogo, this.message, this.status, this.statusLabel, this.profession, this.createdAt, this.initiatedBy}): super._();
  

@override final  int id;
@override final  int? employerId;
@override final  String? employerName;
@override final  String? employerLogo;
@override final  String? message;
@override final  String? status;
@override final  String? statusLabel;
@override final  String? profession;
@override final  String? createdAt;
@override final  String? initiatedBy;

/// Create a copy of ContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactRequestModelCopyWith<_ContactRequestModel> get copyWith => __$ContactRequestModelCopyWithImpl<_ContactRequestModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactRequestModel&&(identical(other.id, id) || other.id == id)&&(identical(other.employerId, employerId) || other.employerId == employerId)&&(identical(other.employerName, employerName) || other.employerName == employerName)&&(identical(other.employerLogo, employerLogo) || other.employerLogo == employerLogo)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.initiatedBy, initiatedBy) || other.initiatedBy == initiatedBy));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,employerId,employerName,employerLogo,message,status,statusLabel,profession,createdAt,initiatedBy);
}

@override
String toString() {
    return 'ContactRequestModel(id: $id, employerId: $employerId, employerName: $employerName, employerLogo: $employerLogo, message: $message, status: $status, statusLabel: $statusLabel, profession: $profession, createdAt: $createdAt, initiatedBy: $initiatedBy)';
}


}

/// @nodoc
abstract mixin class _$ContactRequestModelCopyWith<$Res> implements $ContactRequestModelCopyWith<$Res> {
  factory _$ContactRequestModelCopyWith(_ContactRequestModel value, $Res Function(_ContactRequestModel) _then) = __$ContactRequestModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int? employerId, String? employerName, String? employerLogo, String? message, String? status, String? statusLabel, String? profession, String? createdAt, String? initiatedBy
});




}
/// @nodoc
class __$ContactRequestModelCopyWithImpl<$Res>
    implements _$ContactRequestModelCopyWith<$Res> {
  __$ContactRequestModelCopyWithImpl(this._self, this._then);

  final _ContactRequestModel _self;
  final $Res Function(_ContactRequestModel) _then;

/// Create a copy of ContactRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employerId = freezed,Object? employerName = freezed,Object? employerLogo = freezed,Object? message = freezed,Object? status = freezed,Object? statusLabel = freezed,Object? profession = freezed,Object? createdAt = freezed,Object? initiatedBy = freezed,}) {
  return _then(_ContactRequestModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,employerId: freezed == employerId ? _self.employerId : employerId // ignore: cast_nullable_to_non_nullable
as int?,employerName: freezed == employerName ? _self.employerName : employerName // ignore: cast_nullable_to_non_nullable
as String?,employerLogo: freezed == employerLogo ? _self.employerLogo : employerLogo // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,statusLabel: freezed == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String?,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,initiatedBy: freezed == initiatedBy ? _self.initiatedBy : initiatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
