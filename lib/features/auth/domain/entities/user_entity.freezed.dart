// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserEntity {

 String get id; String get email; String get name; UserType get userType; String? get phone; bool get isVerified; String? get status; int? get countryId; String? get countryName; String? get countryCode; String? get countryFlag; String? get birthDate; int? get genderId; String? get gender; String? get avatar; String? get companyName; String? get crNumber; String? get location;
/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEntityCopyWith<UserEntity> get copyWith => _$UserEntityCopyWithImpl<UserEntity>(this as UserEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.userType, _this.userType) || other.userType == _this.userType)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.countryId, _this.countryId) || other.countryId == _this.countryId)&&(identical(other.countryName, _this.countryName) || other.countryName == _this.countryName)&&(identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode)&&(identical(other.countryFlag, _this.countryFlag) || other.countryFlag == _this.countryFlag)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.genderId, _this.genderId) || other.genderId == _this.genderId)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.crNumber, _this.crNumber) || other.crNumber == _this.crNumber)&&(identical(other.location, _this.location) || other.location == _this.location));
}


@override
int get hashCode {
  final _this = this as UserEntity;
  return Object.hash(runtimeType,_this.id,_this.email,_this.name,_this.userType,_this.phone,_this.isVerified,_this.status,_this.countryId,_this.countryName,_this.countryCode,_this.countryFlag,_this.birthDate,_this.genderId,_this.gender,_this.avatar,_this.companyName,_this.crNumber,_this.location);
}

@override
String toString() {
  final _this = this as UserEntity;
  return 'UserEntity(id: ${_this.id}, email: ${_this.email}, name: ${_this.name}, userType: ${_this.userType}, phone: ${_this.phone}, isVerified: ${_this.isVerified}, status: ${_this.status}, countryId: ${_this.countryId}, countryName: ${_this.countryName}, countryCode: ${_this.countryCode}, countryFlag: ${_this.countryFlag}, birthDate: ${_this.birthDate}, genderId: ${_this.genderId}, gender: ${_this.gender}, avatar: ${_this.avatar}, companyName: ${_this.companyName}, crNumber: ${_this.crNumber}, location: ${_this.location})';
}


}

/// @nodoc
abstract mixin class $UserEntityCopyWith<$Res>  {
  factory $UserEntityCopyWith(UserEntity value, $Res Function(UserEntity) _then) = _$UserEntityCopyWithImpl;
@useResult
$Res call({
 String id, String email, String name, UserType userType, String? phone, bool isVerified, String? status, int? countryId, String? countryName, String? countryCode, String? countryFlag, String? birthDate, int? genderId, String? gender, String? avatar, String? companyName, String? crNumber, String? location
});




}
/// @nodoc
class _$UserEntityCopyWithImpl<$Res>
    implements $UserEntityCopyWith<$Res> {
  _$UserEntityCopyWithImpl(this._self, this._then);

  final UserEntity _self;
  final $Res Function(UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? name = null,Object? userType = null,Object? phone = freezed,Object? isVerified = null,Object? status = freezed,Object? countryId = freezed,Object? countryName = freezed,Object? countryCode = freezed,Object? countryFlag = freezed,Object? birthDate = freezed,Object? genderId = freezed,Object? gender = freezed,Object? avatar = freezed,Object? companyName = freezed,Object? crNumber = freezed,Object? location = freezed,}) {
  return _then(UserEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,countryId: freezed == countryId ? _self.countryId : countryId // ignore: cast_nullable_to_non_nullable
as int?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,countryFlag: freezed == countryFlag ? _self.countryFlag : countryFlag // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,genderId: freezed == genderId ? _self.genderId : genderId // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,crNumber: freezed == crNumber ? _self.crNumber : crNumber // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserEntity].
extension UserEntityPatterns on UserEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String name,  UserType userType,  String? phone,  bool isVerified,  String? status,  int? countryId,  String? countryName,  String? countryCode,  String? countryFlag,  String? birthDate,  int? genderId,  String? gender,  String? avatar,  String? companyName,  String? crNumber,  String? location)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.email,_that.name,_that.userType,_that.phone,_that.isVerified,_that.status,_that.countryId,_that.countryName,_that.countryCode,_that.countryFlag,_that.birthDate,_that.genderId,_that.gender,_that.avatar,_that.companyName,_that.crNumber,_that.location);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String name,  UserType userType,  String? phone,  bool isVerified,  String? status,  int? countryId,  String? countryName,  String? countryCode,  String? countryFlag,  String? birthDate,  int? genderId,  String? gender,  String? avatar,  String? companyName,  String? crNumber,  String? location)  $default,) {final _that = this;
switch (_that) {
case _UserEntity():
return $default(_that.id,_that.email,_that.name,_that.userType,_that.phone,_that.isVerified,_that.status,_that.countryId,_that.countryName,_that.countryCode,_that.countryFlag,_that.birthDate,_that.genderId,_that.gender,_that.avatar,_that.companyName,_that.crNumber,_that.location);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String name,  UserType userType,  String? phone,  bool isVerified,  String? status,  int? countryId,  String? countryName,  String? countryCode,  String? countryFlag,  String? birthDate,  int? genderId,  String? gender,  String? avatar,  String? companyName,  String? crNumber,  String? location)?  $default,) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.email,_that.name,_that.userType,_that.phone,_that.isVerified,_that.status,_that.countryId,_that.countryName,_that.countryCode,_that.countryFlag,_that.birthDate,_that.genderId,_that.gender,_that.avatar,_that.companyName,_that.crNumber,_that.location);case _:
  return null;

}
}

}

/// @nodoc


class _UserEntity implements UserEntity {
  const _UserEntity({required this.id, required this.email, required this.name, required this.userType, this.phone, this.isVerified = false, this.status, this.countryId, this.countryName, this.countryCode, this.countryFlag, this.birthDate, this.genderId, this.gender, this.avatar, this.companyName, this.crNumber, this.location});
  

@override final  String id;
@override final  String email;
@override final  String name;
@override final  UserType userType;
@override final  String? phone;
@override@JsonKey() final  bool isVerified;
@override final  String? status;
@override final  int? countryId;
@override final  String? countryName;
@override final  String? countryCode;
@override final  String? countryFlag;
@override final  String? birthDate;
@override final  int? genderId;
@override final  String? gender;
@override final  String? avatar;
@override final  String? companyName;
@override final  String? crNumber;
@override final  String? location;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEntityCopyWith<_UserEntity> get copyWith => __$UserEntityCopyWithImpl<_UserEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.name, name) || other.name == name)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.status, status) || other.status == status)&&(identical(other.countryId, countryId) || other.countryId == countryId)&&(identical(other.countryName, countryName) || other.countryName == countryName)&&(identical(other.countryCode, countryCode) || other.countryCode == countryCode)&&(identical(other.countryFlag, countryFlag) || other.countryFlag == countryFlag)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.genderId, genderId) || other.genderId == genderId)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.crNumber, crNumber) || other.crNumber == crNumber)&&(identical(other.location, location) || other.location == location));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,email,name,userType,phone,isVerified,status,countryId,countryName,countryCode,countryFlag,birthDate,genderId,gender,avatar,companyName,crNumber,location);
}

@override
String toString() {
    return 'UserEntity(id: $id, email: $email, name: $name, userType: $userType, phone: $phone, isVerified: $isVerified, status: $status, countryId: $countryId, countryName: $countryName, countryCode: $countryCode, countryFlag: $countryFlag, birthDate: $birthDate, genderId: $genderId, gender: $gender, avatar: $avatar, companyName: $companyName, crNumber: $crNumber, location: $location)';
}


}

/// @nodoc
abstract mixin class _$UserEntityCopyWith<$Res> implements $UserEntityCopyWith<$Res> {
  factory _$UserEntityCopyWith(_UserEntity value, $Res Function(_UserEntity) _then) = __$UserEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String name, UserType userType, String? phone, bool isVerified, String? status, int? countryId, String? countryName, String? countryCode, String? countryFlag, String? birthDate, int? genderId, String? gender, String? avatar, String? companyName, String? crNumber, String? location
});




}
/// @nodoc
class __$UserEntityCopyWithImpl<$Res>
    implements _$UserEntityCopyWith<$Res> {
  __$UserEntityCopyWithImpl(this._self, this._then);

  final _UserEntity _self;
  final $Res Function(_UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? name = null,Object? userType = null,Object? phone = freezed,Object? isVerified = null,Object? status = freezed,Object? countryId = freezed,Object? countryName = freezed,Object? countryCode = freezed,Object? countryFlag = freezed,Object? birthDate = freezed,Object? genderId = freezed,Object? gender = freezed,Object? avatar = freezed,Object? companyName = freezed,Object? crNumber = freezed,Object? location = freezed,}) {
  return _then(_UserEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,countryId: freezed == countryId ? _self.countryId : countryId // ignore: cast_nullable_to_non_nullable
as int?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,countryCode: freezed == countryCode ? _self.countryCode : countryCode // ignore: cast_nullable_to_non_nullable
as String?,countryFlag: freezed == countryFlag ? _self.countryFlag : countryFlag // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,genderId: freezed == genderId ? _self.genderId : genderId // ignore: cast_nullable_to_non_nullable
as int?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,crNumber: freezed == crNumber ? _self.crNumber : crNumber // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
