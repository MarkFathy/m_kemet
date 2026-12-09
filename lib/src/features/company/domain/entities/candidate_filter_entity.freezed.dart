// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_filter_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateFilterEntity {

 String get searchQuery; String? get country; String? get profession; String? get experienceYears; String? get qualification; String? get language; String? get gender; int? get minAge; int? get maxAge; bool? get isValidPassport; String? get travelAvailability;
/// Create a copy of CandidateFilterEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateFilterEntityCopyWith<CandidateFilterEntity> get copyWith => _$CandidateFilterEntityCopyWithImpl<CandidateFilterEntity>(this as CandidateFilterEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateFilterEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateFilterEntity&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.profession, _this.profession) || other.profession == _this.profession)&&(identical(other.experienceYears, _this.experienceYears) || other.experienceYears == _this.experienceYears)&&(identical(other.qualification, _this.qualification) || other.qualification == _this.qualification)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.minAge, _this.minAge) || other.minAge == _this.minAge)&&(identical(other.maxAge, _this.maxAge) || other.maxAge == _this.maxAge)&&(identical(other.isValidPassport, _this.isValidPassport) || other.isValidPassport == _this.isValidPassport)&&(identical(other.travelAvailability, _this.travelAvailability) || other.travelAvailability == _this.travelAvailability));
}


@override
int get hashCode {
  final _this = this as CandidateFilterEntity;
  return Object.hash(runtimeType,_this.searchQuery,_this.country,_this.profession,_this.experienceYears,_this.qualification,_this.language,_this.gender,_this.minAge,_this.maxAge,_this.isValidPassport,_this.travelAvailability);
}

@override
String toString() {
  final _this = this as CandidateFilterEntity;
  return 'CandidateFilterEntity(searchQuery: ${_this.searchQuery}, country: ${_this.country}, profession: ${_this.profession}, experienceYears: ${_this.experienceYears}, qualification: ${_this.qualification}, language: ${_this.language}, gender: ${_this.gender}, minAge: ${_this.minAge}, maxAge: ${_this.maxAge}, isValidPassport: ${_this.isValidPassport}, travelAvailability: ${_this.travelAvailability})';
}


}

/// @nodoc
abstract mixin class $CandidateFilterEntityCopyWith<$Res>  {
  factory $CandidateFilterEntityCopyWith(CandidateFilterEntity value, $Res Function(CandidateFilterEntity) _then) = _$CandidateFilterEntityCopyWithImpl;
@useResult
$Res call({
 String searchQuery, String? country, String? profession, String? experienceYears, String? qualification, String? language, String? gender, int? minAge, int? maxAge, bool? isValidPassport, String? travelAvailability
});




}
/// @nodoc
class _$CandidateFilterEntityCopyWithImpl<$Res>
    implements $CandidateFilterEntityCopyWith<$Res> {
  _$CandidateFilterEntityCopyWithImpl(this._self, this._then);

  final CandidateFilterEntity _self;
  final $Res Function(CandidateFilterEntity) _then;

/// Create a copy of CandidateFilterEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? searchQuery = null,Object? country = freezed,Object? profession = freezed,Object? experienceYears = freezed,Object? qualification = freezed,Object? language = freezed,Object? gender = freezed,Object? minAge = freezed,Object? maxAge = freezed,Object? isValidPassport = freezed,Object? travelAvailability = freezed,}) {
  return _then(CandidateFilterEntity(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String?,experienceYears: freezed == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as String?,qualification: freezed == qualification ? _self.qualification : qualification // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,minAge: freezed == minAge ? _self.minAge : minAge // ignore: cast_nullable_to_non_nullable
as int?,maxAge: freezed == maxAge ? _self.maxAge : maxAge // ignore: cast_nullable_to_non_nullable
as int?,isValidPassport: freezed == isValidPassport ? _self.isValidPassport : isValidPassport // ignore: cast_nullable_to_non_nullable
as bool?,travelAvailability: freezed == travelAvailability ? _self.travelAvailability : travelAvailability // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CandidateFilterEntity].
extension CandidateFilterEntityPatterns on CandidateFilterEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateFilterEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateFilterEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateFilterEntity value)  $default,){
final _that = this;
switch (_that) {
case _CandidateFilterEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateFilterEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateFilterEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String searchQuery,  String? country,  String? profession,  String? experienceYears,  String? qualification,  String? language,  String? gender,  int? minAge,  int? maxAge,  bool? isValidPassport,  String? travelAvailability)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateFilterEntity() when $default != null:
return $default(_that.searchQuery,_that.country,_that.profession,_that.experienceYears,_that.qualification,_that.language,_that.gender,_that.minAge,_that.maxAge,_that.isValidPassport,_that.travelAvailability);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String searchQuery,  String? country,  String? profession,  String? experienceYears,  String? qualification,  String? language,  String? gender,  int? minAge,  int? maxAge,  bool? isValidPassport,  String? travelAvailability)  $default,) {final _that = this;
switch (_that) {
case _CandidateFilterEntity():
return $default(_that.searchQuery,_that.country,_that.profession,_that.experienceYears,_that.qualification,_that.language,_that.gender,_that.minAge,_that.maxAge,_that.isValidPassport,_that.travelAvailability);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String searchQuery,  String? country,  String? profession,  String? experienceYears,  String? qualification,  String? language,  String? gender,  int? minAge,  int? maxAge,  bool? isValidPassport,  String? travelAvailability)?  $default,) {final _that = this;
switch (_that) {
case _CandidateFilterEntity() when $default != null:
return $default(_that.searchQuery,_that.country,_that.profession,_that.experienceYears,_that.qualification,_that.language,_that.gender,_that.minAge,_that.maxAge,_that.isValidPassport,_that.travelAvailability);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateFilterEntity extends CandidateFilterEntity {
  const _CandidateFilterEntity({this.searchQuery = '', this.country, this.profession, this.experienceYears, this.qualification, this.language, this.gender, this.minAge, this.maxAge, this.isValidPassport, this.travelAvailability}): super._();
  

@override@JsonKey() final  String searchQuery;
@override final  String? country;
@override final  String? profession;
@override final  String? experienceYears;
@override final  String? qualification;
@override final  String? language;
@override final  String? gender;
@override final  int? minAge;
@override final  int? maxAge;
@override final  bool? isValidPassport;
@override final  String? travelAvailability;

/// Create a copy of CandidateFilterEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateFilterEntityCopyWith<_CandidateFilterEntity> get copyWith => __$CandidateFilterEntityCopyWithImpl<_CandidateFilterEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateFilterEntity&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.country, country) || other.country == country)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.experienceYears, experienceYears) || other.experienceYears == experienceYears)&&(identical(other.qualification, qualification) || other.qualification == qualification)&&(identical(other.language, language) || other.language == language)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.minAge, minAge) || other.minAge == minAge)&&(identical(other.maxAge, maxAge) || other.maxAge == maxAge)&&(identical(other.isValidPassport, isValidPassport) || other.isValidPassport == isValidPassport)&&(identical(other.travelAvailability, travelAvailability) || other.travelAvailability == travelAvailability));
}


@override
int get hashCode {
    return Object.hash(runtimeType,searchQuery,country,profession,experienceYears,qualification,language,gender,minAge,maxAge,isValidPassport,travelAvailability);
}

@override
String toString() {
    return 'CandidateFilterEntity(searchQuery: $searchQuery, country: $country, profession: $profession, experienceYears: $experienceYears, qualification: $qualification, language: $language, gender: $gender, minAge: $minAge, maxAge: $maxAge, isValidPassport: $isValidPassport, travelAvailability: $travelAvailability)';
}


}

/// @nodoc
abstract mixin class _$CandidateFilterEntityCopyWith<$Res> implements $CandidateFilterEntityCopyWith<$Res> {
  factory _$CandidateFilterEntityCopyWith(_CandidateFilterEntity value, $Res Function(_CandidateFilterEntity) _then) = __$CandidateFilterEntityCopyWithImpl;
@override @useResult
$Res call({
 String searchQuery, String? country, String? profession, String? experienceYears, String? qualification, String? language, String? gender, int? minAge, int? maxAge, bool? isValidPassport, String? travelAvailability
});




}
/// @nodoc
class __$CandidateFilterEntityCopyWithImpl<$Res>
    implements _$CandidateFilterEntityCopyWith<$Res> {
  __$CandidateFilterEntityCopyWithImpl(this._self, this._then);

  final _CandidateFilterEntity _self;
  final $Res Function(_CandidateFilterEntity) _then;

/// Create a copy of CandidateFilterEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? searchQuery = null,Object? country = freezed,Object? profession = freezed,Object? experienceYears = freezed,Object? qualification = freezed,Object? language = freezed,Object? gender = freezed,Object? minAge = freezed,Object? maxAge = freezed,Object? isValidPassport = freezed,Object? travelAvailability = freezed,}) {
  return _then(_CandidateFilterEntity(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String?,experienceYears: freezed == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as String?,qualification: freezed == qualification ? _self.qualification : qualification // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,minAge: freezed == minAge ? _self.minAge : minAge // ignore: cast_nullable_to_non_nullable
as int?,maxAge: freezed == maxAge ? _self.maxAge : maxAge // ignore: cast_nullable_to_non_nullable
as int?,isValidPassport: freezed == isValidPassport ? _self.isValidPassport : isValidPassport // ignore: cast_nullable_to_non_nullable
as bool?,travelAvailability: freezed == travelAvailability ? _self.travelAvailability : travelAvailability // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
