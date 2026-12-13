// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_listing_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyListingEntity {

 int get id; String get companyName; int? get userId; String? get industry; int? get professionId; ProfessionEntity? get profession; String? get salary; String? get age; int? get countryId; CountryEntity? get country; String? get city; String? get address; DateTime? get createdAt; bool get hasApplied;
/// Create a copy of CompanyListingEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyListingEntityCopyWith<CompanyListingEntity> get copyWith => _$CompanyListingEntityCopyWithImpl<CompanyListingEntity>(this as CompanyListingEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompanyListingEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyListingEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.industry, _this.industry) || other.industry == _this.industry)&&(identical(other.professionId, _this.professionId) || other.professionId == _this.professionId)&&(identical(other.profession, _this.profession) || other.profession == _this.profession)&&(identical(other.salary, _this.salary) || other.salary == _this.salary)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.countryId, _this.countryId) || other.countryId == _this.countryId)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.hasApplied, _this.hasApplied) || other.hasApplied == _this.hasApplied));
}


@override
int get hashCode {
  final _this = this as CompanyListingEntity;
  return Object.hash(runtimeType,_this.id,_this.companyName,_this.userId,_this.industry,_this.professionId,_this.profession,_this.salary,_this.age,_this.countryId,_this.country,_this.city,_this.address,_this.createdAt,_this.hasApplied);
}

@override
String toString() {
  final _this = this as CompanyListingEntity;
  return 'CompanyListingEntity(id: ${_this.id}, companyName: ${_this.companyName}, userId: ${_this.userId}, industry: ${_this.industry}, professionId: ${_this.professionId}, profession: ${_this.profession}, salary: ${_this.salary}, age: ${_this.age}, countryId: ${_this.countryId}, country: ${_this.country}, city: ${_this.city}, address: ${_this.address}, createdAt: ${_this.createdAt}, hasApplied: ${_this.hasApplied})';
}


}

/// @nodoc
abstract mixin class $CompanyListingEntityCopyWith<$Res>  {
  factory $CompanyListingEntityCopyWith(CompanyListingEntity value, $Res Function(CompanyListingEntity) _then) = _$CompanyListingEntityCopyWithImpl;
@useResult
$Res call({
 int id, String companyName, int? userId, String? industry, int? professionId, ProfessionEntity? profession, String? salary, String? age, int? countryId, CountryEntity? country, String? city, String? address, DateTime? createdAt, bool hasApplied
});


$ProfessionEntityCopyWith<$Res>? get profession;$CountryEntityCopyWith<$Res>? get country;

}
/// @nodoc
class _$CompanyListingEntityCopyWithImpl<$Res>
    implements $CompanyListingEntityCopyWith<$Res> {
  _$CompanyListingEntityCopyWithImpl(this._self, this._then);

  final CompanyListingEntity _self;
  final $Res Function(CompanyListingEntity) _then;

/// Create a copy of CompanyListingEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? companyName = null,Object? userId = freezed,Object? industry = freezed,Object? professionId = freezed,Object? profession = freezed,Object? salary = freezed,Object? age = freezed,Object? countryId = freezed,Object? country = freezed,Object? city = freezed,Object? address = freezed,Object? createdAt = freezed,Object? hasApplied = null,}) {
  return _then(CompanyListingEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,industry: freezed == industry ? _self.industry : industry // ignore: cast_nullable_to_non_nullable
as String?,professionId: freezed == professionId ? _self.professionId : professionId // ignore: cast_nullable_to_non_nullable
as int?,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as ProfessionEntity?,salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as String?,countryId: freezed == countryId ? _self.countryId : countryId // ignore: cast_nullable_to_non_nullable
as int?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as CountryEntity?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,hasApplied: null == hasApplied ? _self.hasApplied : hasApplied // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CompanyListingEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfessionEntityCopyWith<$Res>? get profession {
    if (_self.profession == null) {
    return null;
  }

  return $ProfessionEntityCopyWith<$Res>(_self.profession!, (value) {
    return _then(_self.copyWith(profession: value));
  });
}/// Create a copy of CompanyListingEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CountryEntityCopyWith<$Res>? get country {
    if (_self.country == null) {
    return null;
  }

  return $CountryEntityCopyWith<$Res>(_self.country!, (value) {
    return _then(_self.copyWith(country: value));
  });
}
}


/// Adds pattern-matching-related methods to [CompanyListingEntity].
extension CompanyListingEntityPatterns on CompanyListingEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompanyListingEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompanyListingEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompanyListingEntity value)  $default,){
final _that = this;
switch (_that) {
case _CompanyListingEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompanyListingEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CompanyListingEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String companyName,  int? userId,  String? industry,  int? professionId,  ProfessionEntity? profession,  String? salary,  String? age,  int? countryId,  CountryEntity? country,  String? city,  String? address,  DateTime? createdAt,  bool hasApplied)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompanyListingEntity() when $default != null:
return $default(_that.id,_that.companyName,_that.userId,_that.industry,_that.professionId,_that.profession,_that.salary,_that.age,_that.countryId,_that.country,_that.city,_that.address,_that.createdAt,_that.hasApplied);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String companyName,  int? userId,  String? industry,  int? professionId,  ProfessionEntity? profession,  String? salary,  String? age,  int? countryId,  CountryEntity? country,  String? city,  String? address,  DateTime? createdAt,  bool hasApplied)  $default,) {final _that = this;
switch (_that) {
case _CompanyListingEntity():
return $default(_that.id,_that.companyName,_that.userId,_that.industry,_that.professionId,_that.profession,_that.salary,_that.age,_that.countryId,_that.country,_that.city,_that.address,_that.createdAt,_that.hasApplied);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String companyName,  int? userId,  String? industry,  int? professionId,  ProfessionEntity? profession,  String? salary,  String? age,  int? countryId,  CountryEntity? country,  String? city,  String? address,  DateTime? createdAt,  bool hasApplied)?  $default,) {final _that = this;
switch (_that) {
case _CompanyListingEntity() when $default != null:
return $default(_that.id,_that.companyName,_that.userId,_that.industry,_that.professionId,_that.profession,_that.salary,_that.age,_that.countryId,_that.country,_that.city,_that.address,_that.createdAt,_that.hasApplied);case _:
  return null;

}
}

}

/// @nodoc


class _CompanyListingEntity extends CompanyListingEntity {
  const _CompanyListingEntity({required this.id, required this.companyName, this.userId, this.industry, this.professionId, this.profession, this.salary, this.age, this.countryId, this.country, this.city, this.address, this.createdAt, this.hasApplied = false}): super._();
  

@override final  int id;
@override final  String companyName;
@override final  int? userId;
@override final  String? industry;
@override final  int? professionId;
@override final  ProfessionEntity? profession;
@override final  String? salary;
@override final  String? age;
@override final  int? countryId;
@override final  CountryEntity? country;
@override final  String? city;
@override final  String? address;
@override final  DateTime? createdAt;
@override@JsonKey() final  bool hasApplied;

/// Create a copy of CompanyListingEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompanyListingEntityCopyWith<_CompanyListingEntity> get copyWith => __$CompanyListingEntityCopyWithImpl<_CompanyListingEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompanyListingEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.industry, industry) || other.industry == industry)&&(identical(other.professionId, professionId) || other.professionId == professionId)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.salary, salary) || other.salary == salary)&&(identical(other.age, age) || other.age == age)&&(identical(other.countryId, countryId) || other.countryId == countryId)&&(identical(other.country, country) || other.country == country)&&(identical(other.city, city) || other.city == city)&&(identical(other.address, address) || other.address == address)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.hasApplied, hasApplied) || other.hasApplied == hasApplied));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,companyName,userId,industry,professionId,profession,salary,age,countryId,country,city,address,createdAt,hasApplied);
}

@override
String toString() {
    return 'CompanyListingEntity(id: $id, companyName: $companyName, userId: $userId, industry: $industry, professionId: $professionId, profession: $profession, salary: $salary, age: $age, countryId: $countryId, country: $country, city: $city, address: $address, createdAt: $createdAt, hasApplied: $hasApplied)';
}


}

/// @nodoc
abstract mixin class _$CompanyListingEntityCopyWith<$Res> implements $CompanyListingEntityCopyWith<$Res> {
  factory _$CompanyListingEntityCopyWith(_CompanyListingEntity value, $Res Function(_CompanyListingEntity) _then) = __$CompanyListingEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String companyName, int? userId, String? industry, int? professionId, ProfessionEntity? profession, String? salary, String? age, int? countryId, CountryEntity? country, String? city, String? address, DateTime? createdAt, bool hasApplied
});


@override $ProfessionEntityCopyWith<$Res>? get profession;@override $CountryEntityCopyWith<$Res>? get country;

}
/// @nodoc
class __$CompanyListingEntityCopyWithImpl<$Res>
    implements _$CompanyListingEntityCopyWith<$Res> {
  __$CompanyListingEntityCopyWithImpl(this._self, this._then);

  final _CompanyListingEntity _self;
  final $Res Function(_CompanyListingEntity) _then;

/// Create a copy of CompanyListingEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? companyName = null,Object? userId = freezed,Object? industry = freezed,Object? professionId = freezed,Object? profession = freezed,Object? salary = freezed,Object? age = freezed,Object? countryId = freezed,Object? country = freezed,Object? city = freezed,Object? address = freezed,Object? createdAt = freezed,Object? hasApplied = null,}) {
  return _then(_CompanyListingEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,industry: freezed == industry ? _self.industry : industry // ignore: cast_nullable_to_non_nullable
as String?,professionId: freezed == professionId ? _self.professionId : professionId // ignore: cast_nullable_to_non_nullable
as int?,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as ProfessionEntity?,salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as String?,countryId: freezed == countryId ? _self.countryId : countryId // ignore: cast_nullable_to_non_nullable
as int?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as CountryEntity?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,hasApplied: null == hasApplied ? _self.hasApplied : hasApplied // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CompanyListingEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfessionEntityCopyWith<$Res>? get profession {
    if (_self.profession == null) {
    return null;
  }

  return $ProfessionEntityCopyWith<$Res>(_self.profession!, (value) {
    return _then(_self.copyWith(profession: value));
  });
}/// Create a copy of CompanyListingEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CountryEntityCopyWith<$Res>? get country {
    if (_self.country == null) {
    return null;
  }

  return $CountryEntityCopyWith<$Res>(_self.country!, (value) {
    return _then(_self.copyWith(country: value));
  });
}
}

// dart format on
