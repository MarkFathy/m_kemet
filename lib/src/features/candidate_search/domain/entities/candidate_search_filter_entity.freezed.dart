// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_search_filter_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateSearchFilterEntity {

 String get searchQuery; int? get countryId; String? get countryName; int? get professionId; String? get professionName; String? get gender; bool? get isValidPassport; int? get experienceLevelId; String? get experienceYears; int? get qualificationId;
/// Create a copy of CandidateSearchFilterEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateSearchFilterEntityCopyWith<CandidateSearchFilterEntity> get copyWith => _$CandidateSearchFilterEntityCopyWithImpl<CandidateSearchFilterEntity>(this as CandidateSearchFilterEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateSearchFilterEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateSearchFilterEntity&&(identical(other.searchQuery, _this.searchQuery) || other.searchQuery == _this.searchQuery)&&(identical(other.countryId, _this.countryId) || other.countryId == _this.countryId)&&(identical(other.countryName, _this.countryName) || other.countryName == _this.countryName)&&(identical(other.professionId, _this.professionId) || other.professionId == _this.professionId)&&(identical(other.professionName, _this.professionName) || other.professionName == _this.professionName)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.isValidPassport, _this.isValidPassport) || other.isValidPassport == _this.isValidPassport)&&(identical(other.experienceLevelId, _this.experienceLevelId) || other.experienceLevelId == _this.experienceLevelId)&&(identical(other.experienceYears, _this.experienceYears) || other.experienceYears == _this.experienceYears)&&(identical(other.qualificationId, _this.qualificationId) || other.qualificationId == _this.qualificationId));
}


@override
int get hashCode {
  final _this = this as CandidateSearchFilterEntity;
  return Object.hash(runtimeType,_this.searchQuery,_this.countryId,_this.countryName,_this.professionId,_this.professionName,_this.gender,_this.isValidPassport,_this.experienceLevelId,_this.experienceYears,_this.qualificationId);
}

@override
String toString() {
  final _this = this as CandidateSearchFilterEntity;
  return 'CandidateSearchFilterEntity(searchQuery: ${_this.searchQuery}, countryId: ${_this.countryId}, countryName: ${_this.countryName}, professionId: ${_this.professionId}, professionName: ${_this.professionName}, gender: ${_this.gender}, isValidPassport: ${_this.isValidPassport}, experienceLevelId: ${_this.experienceLevelId}, experienceYears: ${_this.experienceYears}, qualificationId: ${_this.qualificationId})';
}


}

/// @nodoc
abstract mixin class $CandidateSearchFilterEntityCopyWith<$Res>  {
  factory $CandidateSearchFilterEntityCopyWith(CandidateSearchFilterEntity value, $Res Function(CandidateSearchFilterEntity) _then) = _$CandidateSearchFilterEntityCopyWithImpl;
@useResult
$Res call({
 String searchQuery, int? countryId, String? countryName, int? professionId, String? professionName, String? gender, bool? isValidPassport, int? experienceLevelId, String? experienceYears, int? qualificationId
});




}
/// @nodoc
class _$CandidateSearchFilterEntityCopyWithImpl<$Res>
    implements $CandidateSearchFilterEntityCopyWith<$Res> {
  _$CandidateSearchFilterEntityCopyWithImpl(this._self, this._then);

  final CandidateSearchFilterEntity _self;
  final $Res Function(CandidateSearchFilterEntity) _then;

/// Create a copy of CandidateSearchFilterEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? searchQuery = null,Object? countryId = freezed,Object? countryName = freezed,Object? professionId = freezed,Object? professionName = freezed,Object? gender = freezed,Object? isValidPassport = freezed,Object? experienceLevelId = freezed,Object? experienceYears = freezed,Object? qualificationId = freezed,}) {
  return _then(CandidateSearchFilterEntity(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,countryId: freezed == countryId ? _self.countryId : countryId // ignore: cast_nullable_to_non_nullable
as int?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,professionId: freezed == professionId ? _self.professionId : professionId // ignore: cast_nullable_to_non_nullable
as int?,professionName: freezed == professionName ? _self.professionName : professionName // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,isValidPassport: freezed == isValidPassport ? _self.isValidPassport : isValidPassport // ignore: cast_nullable_to_non_nullable
as bool?,experienceLevelId: freezed == experienceLevelId ? _self.experienceLevelId : experienceLevelId // ignore: cast_nullable_to_non_nullable
as int?,experienceYears: freezed == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as String?,qualificationId: freezed == qualificationId ? _self.qualificationId : qualificationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CandidateSearchFilterEntity].
extension CandidateSearchFilterEntityPatterns on CandidateSearchFilterEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateSearchFilterEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateSearchFilterEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateSearchFilterEntity value)  $default,){
final _that = this;
switch (_that) {
case _CandidateSearchFilterEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateSearchFilterEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateSearchFilterEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String searchQuery,  int? countryId,  String? countryName,  int? professionId,  String? professionName,  String? gender,  bool? isValidPassport,  int? experienceLevelId,  String? experienceYears,  int? qualificationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateSearchFilterEntity() when $default != null:
return $default(_that.searchQuery,_that.countryId,_that.countryName,_that.professionId,_that.professionName,_that.gender,_that.isValidPassport,_that.experienceLevelId,_that.experienceYears,_that.qualificationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String searchQuery,  int? countryId,  String? countryName,  int? professionId,  String? professionName,  String? gender,  bool? isValidPassport,  int? experienceLevelId,  String? experienceYears,  int? qualificationId)  $default,) {final _that = this;
switch (_that) {
case _CandidateSearchFilterEntity():
return $default(_that.searchQuery,_that.countryId,_that.countryName,_that.professionId,_that.professionName,_that.gender,_that.isValidPassport,_that.experienceLevelId,_that.experienceYears,_that.qualificationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String searchQuery,  int? countryId,  String? countryName,  int? professionId,  String? professionName,  String? gender,  bool? isValidPassport,  int? experienceLevelId,  String? experienceYears,  int? qualificationId)?  $default,) {final _that = this;
switch (_that) {
case _CandidateSearchFilterEntity() when $default != null:
return $default(_that.searchQuery,_that.countryId,_that.countryName,_that.professionId,_that.professionName,_that.gender,_that.isValidPassport,_that.experienceLevelId,_that.experienceYears,_that.qualificationId);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateSearchFilterEntity extends CandidateSearchFilterEntity {
  const _CandidateSearchFilterEntity({this.searchQuery = '', this.countryId, this.countryName, this.professionId, this.professionName, this.gender, this.isValidPassport, this.experienceLevelId, this.experienceYears, this.qualificationId}): super._();
  

@override@JsonKey() final  String searchQuery;
@override final  int? countryId;
@override final  String? countryName;
@override final  int? professionId;
@override final  String? professionName;
@override final  String? gender;
@override final  bool? isValidPassport;
@override final  int? experienceLevelId;
@override final  String? experienceYears;
@override final  int? qualificationId;

/// Create a copy of CandidateSearchFilterEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateSearchFilterEntityCopyWith<_CandidateSearchFilterEntity> get copyWith => __$CandidateSearchFilterEntityCopyWithImpl<_CandidateSearchFilterEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateSearchFilterEntity&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.countryId, countryId) || other.countryId == countryId)&&(identical(other.countryName, countryName) || other.countryName == countryName)&&(identical(other.professionId, professionId) || other.professionId == professionId)&&(identical(other.professionName, professionName) || other.professionName == professionName)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.isValidPassport, isValidPassport) || other.isValidPassport == isValidPassport)&&(identical(other.experienceLevelId, experienceLevelId) || other.experienceLevelId == experienceLevelId)&&(identical(other.experienceYears, experienceYears) || other.experienceYears == experienceYears)&&(identical(other.qualificationId, qualificationId) || other.qualificationId == qualificationId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,searchQuery,countryId,countryName,professionId,professionName,gender,isValidPassport,experienceLevelId,experienceYears,qualificationId);
}

@override
String toString() {
    return 'CandidateSearchFilterEntity(searchQuery: $searchQuery, countryId: $countryId, countryName: $countryName, professionId: $professionId, professionName: $professionName, gender: $gender, isValidPassport: $isValidPassport, experienceLevelId: $experienceLevelId, experienceYears: $experienceYears, qualificationId: $qualificationId)';
}


}

/// @nodoc
abstract mixin class _$CandidateSearchFilterEntityCopyWith<$Res> implements $CandidateSearchFilterEntityCopyWith<$Res> {
  factory _$CandidateSearchFilterEntityCopyWith(_CandidateSearchFilterEntity value, $Res Function(_CandidateSearchFilterEntity) _then) = __$CandidateSearchFilterEntityCopyWithImpl;
@override @useResult
$Res call({
 String searchQuery, int? countryId, String? countryName, int? professionId, String? professionName, String? gender, bool? isValidPassport, int? experienceLevelId, String? experienceYears, int? qualificationId
});




}
/// @nodoc
class __$CandidateSearchFilterEntityCopyWithImpl<$Res>
    implements _$CandidateSearchFilterEntityCopyWith<$Res> {
  __$CandidateSearchFilterEntityCopyWithImpl(this._self, this._then);

  final _CandidateSearchFilterEntity _self;
  final $Res Function(_CandidateSearchFilterEntity) _then;

/// Create a copy of CandidateSearchFilterEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? searchQuery = null,Object? countryId = freezed,Object? countryName = freezed,Object? professionId = freezed,Object? professionName = freezed,Object? gender = freezed,Object? isValidPassport = freezed,Object? experienceLevelId = freezed,Object? experienceYears = freezed,Object? qualificationId = freezed,}) {
  return _then(_CandidateSearchFilterEntity(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,countryId: freezed == countryId ? _self.countryId : countryId // ignore: cast_nullable_to_non_nullable
as int?,countryName: freezed == countryName ? _self.countryName : countryName // ignore: cast_nullable_to_non_nullable
as String?,professionId: freezed == professionId ? _self.professionId : professionId // ignore: cast_nullable_to_non_nullable
as int?,professionName: freezed == professionName ? _self.professionName : professionName // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,isValidPassport: freezed == isValidPassport ? _self.isValidPassport : isValidPassport // ignore: cast_nullable_to_non_nullable
as bool?,experienceLevelId: freezed == experienceLevelId ? _self.experienceLevelId : experienceLevelId // ignore: cast_nullable_to_non_nullable
as int?,experienceYears: freezed == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as String?,qualificationId: freezed == qualificationId ? _self.qualificationId : qualificationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
