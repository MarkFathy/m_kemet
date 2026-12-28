// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_profile_update_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateProfileUpdateRequestModel {

 String? get name; String? get birthDate; int? get genderId; int? get currentCountryId; int? get qualificationId; String? get qualification; String? get subSpecialization; int? get experienceYears; int? get experienceLevelId; String? get expectedSalary; List<String>? get languages; List<String>? get skills; String? get summary; int? get professionId; List<int>? get targetCountryIds;
/// Create a copy of CandidateProfileUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateProfileUpdateRequestModelCopyWith<CandidateProfileUpdateRequestModel> get copyWith => _$CandidateProfileUpdateRequestModelCopyWithImpl<CandidateProfileUpdateRequestModel>(this as CandidateProfileUpdateRequestModel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateProfileUpdateRequestModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateProfileUpdateRequestModel&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.genderId, _this.genderId) || other.genderId == _this.genderId)&&(identical(other.currentCountryId, _this.currentCountryId) || other.currentCountryId == _this.currentCountryId)&&(identical(other.qualificationId, _this.qualificationId) || other.qualificationId == _this.qualificationId)&&(identical(other.qualification, _this.qualification) || other.qualification == _this.qualification)&&(identical(other.subSpecialization, _this.subSpecialization) || other.subSpecialization == _this.subSpecialization)&&(identical(other.experienceYears, _this.experienceYears) || other.experienceYears == _this.experienceYears)&&(identical(other.experienceLevelId, _this.experienceLevelId) || other.experienceLevelId == _this.experienceLevelId)&&(identical(other.expectedSalary, _this.expectedSalary) || other.expectedSalary == _this.expectedSalary)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.professionId, _this.professionId) || other.professionId == _this.professionId)&&const DeepCollectionEquality().equals(other.targetCountryIds, _this.targetCountryIds));
}


@override
int get hashCode {
  final _this = this as CandidateProfileUpdateRequestModel;
  return Object.hash(runtimeType,_this.name,_this.birthDate,_this.genderId,_this.currentCountryId,_this.qualificationId,_this.qualification,_this.subSpecialization,_this.experienceYears,_this.experienceLevelId,_this.expectedSalary,const DeepCollectionEquality().hash(_this.languages),const DeepCollectionEquality().hash(_this.skills),_this.summary,_this.professionId,const DeepCollectionEquality().hash(_this.targetCountryIds));
}

@override
String toString() {
  final _this = this as CandidateProfileUpdateRequestModel;
  return 'CandidateProfileUpdateRequestModel(name: ${_this.name}, birthDate: ${_this.birthDate}, genderId: ${_this.genderId}, currentCountryId: ${_this.currentCountryId}, qualificationId: ${_this.qualificationId}, qualification: ${_this.qualification}, subSpecialization: ${_this.subSpecialization}, experienceYears: ${_this.experienceYears}, experienceLevelId: ${_this.experienceLevelId}, expectedSalary: ${_this.expectedSalary}, languages: ${_this.languages}, skills: ${_this.skills}, summary: ${_this.summary}, professionId: ${_this.professionId}, targetCountryIds: ${_this.targetCountryIds})';
}


}

/// @nodoc
abstract mixin class $CandidateProfileUpdateRequestModelCopyWith<$Res>  {
  factory $CandidateProfileUpdateRequestModelCopyWith(CandidateProfileUpdateRequestModel value, $Res Function(CandidateProfileUpdateRequestModel) _then) = _$CandidateProfileUpdateRequestModelCopyWithImpl;
@useResult
$Res call({
 String? name, String? birthDate, int? genderId, int? currentCountryId, int? qualificationId, String? qualification, String? subSpecialization, int? experienceYears, int? experienceLevelId, String? expectedSalary, List<String>? languages, List<String>? skills, String? summary, int? professionId, List<int>? targetCountryIds
});




}
/// @nodoc
class _$CandidateProfileUpdateRequestModelCopyWithImpl<$Res>
    implements $CandidateProfileUpdateRequestModelCopyWith<$Res> {
  _$CandidateProfileUpdateRequestModelCopyWithImpl(this._self, this._then);

  final CandidateProfileUpdateRequestModel _self;
  final $Res Function(CandidateProfileUpdateRequestModel) _then;

/// Create a copy of CandidateProfileUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? birthDate = freezed,Object? genderId = freezed,Object? currentCountryId = freezed,Object? qualificationId = freezed,Object? qualification = freezed,Object? subSpecialization = freezed,Object? experienceYears = freezed,Object? experienceLevelId = freezed,Object? expectedSalary = freezed,Object? languages = freezed,Object? skills = freezed,Object? summary = freezed,Object? professionId = freezed,Object? targetCountryIds = freezed,}) {
  return _then(CandidateProfileUpdateRequestModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,genderId: freezed == genderId ? _self.genderId : genderId // ignore: cast_nullable_to_non_nullable
as int?,currentCountryId: freezed == currentCountryId ? _self.currentCountryId : currentCountryId // ignore: cast_nullable_to_non_nullable
as int?,qualificationId: freezed == qualificationId ? _self.qualificationId : qualificationId // ignore: cast_nullable_to_non_nullable
as int?,qualification: freezed == qualification ? _self.qualification : qualification // ignore: cast_nullable_to_non_nullable
as String?,subSpecialization: freezed == subSpecialization ? _self.subSpecialization : subSpecialization // ignore: cast_nullable_to_non_nullable
as String?,experienceYears: freezed == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as int?,experienceLevelId: freezed == experienceLevelId ? _self.experienceLevelId : experienceLevelId // ignore: cast_nullable_to_non_nullable
as int?,expectedSalary: freezed == expectedSalary ? _self.expectedSalary : expectedSalary // ignore: cast_nullable_to_non_nullable
as String?,languages: freezed == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>?,skills: freezed == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,professionId: freezed == professionId ? _self.professionId : professionId // ignore: cast_nullable_to_non_nullable
as int?,targetCountryIds: freezed == targetCountryIds ? _self.targetCountryIds : targetCountryIds // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CandidateProfileUpdateRequestModel].
extension CandidateProfileUpdateRequestModelPatterns on CandidateProfileUpdateRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateProfileUpdateRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateProfileUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateProfileUpdateRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _CandidateProfileUpdateRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateProfileUpdateRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateProfileUpdateRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? birthDate,  int? genderId,  int? currentCountryId,  int? qualificationId,  String? qualification,  String? subSpecialization,  int? experienceYears,  int? experienceLevelId,  String? expectedSalary,  List<String>? languages,  List<String>? skills,  String? summary,  int? professionId,  List<int>? targetCountryIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateProfileUpdateRequestModel() when $default != null:
return $default(_that.name,_that.birthDate,_that.genderId,_that.currentCountryId,_that.qualificationId,_that.qualification,_that.subSpecialization,_that.experienceYears,_that.experienceLevelId,_that.expectedSalary,_that.languages,_that.skills,_that.summary,_that.professionId,_that.targetCountryIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? birthDate,  int? genderId,  int? currentCountryId,  int? qualificationId,  String? qualification,  String? subSpecialization,  int? experienceYears,  int? experienceLevelId,  String? expectedSalary,  List<String>? languages,  List<String>? skills,  String? summary,  int? professionId,  List<int>? targetCountryIds)  $default,) {final _that = this;
switch (_that) {
case _CandidateProfileUpdateRequestModel():
return $default(_that.name,_that.birthDate,_that.genderId,_that.currentCountryId,_that.qualificationId,_that.qualification,_that.subSpecialization,_that.experienceYears,_that.experienceLevelId,_that.expectedSalary,_that.languages,_that.skills,_that.summary,_that.professionId,_that.targetCountryIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? birthDate,  int? genderId,  int? currentCountryId,  int? qualificationId,  String? qualification,  String? subSpecialization,  int? experienceYears,  int? experienceLevelId,  String? expectedSalary,  List<String>? languages,  List<String>? skills,  String? summary,  int? professionId,  List<int>? targetCountryIds)?  $default,) {final _that = this;
switch (_that) {
case _CandidateProfileUpdateRequestModel() when $default != null:
return $default(_that.name,_that.birthDate,_that.genderId,_that.currentCountryId,_that.qualificationId,_that.qualification,_that.subSpecialization,_that.experienceYears,_that.experienceLevelId,_that.expectedSalary,_that.languages,_that.skills,_that.summary,_that.professionId,_that.targetCountryIds);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateProfileUpdateRequestModel extends CandidateProfileUpdateRequestModel {
  const _CandidateProfileUpdateRequestModel({this.name, this.birthDate, this.genderId, this.currentCountryId, this.qualificationId, this.qualification, this.subSpecialization, this.experienceYears, this.experienceLevelId, this.expectedSalary,  List<String>? languages,  List<String>? skills, this.summary, this.professionId,  List<int>? targetCountryIds}): _languages = languages,_skills = skills,_targetCountryIds = targetCountryIds,super._();
  

@override final  String? name;
@override final  String? birthDate;
@override final  int? genderId;
@override final  int? currentCountryId;
@override final  int? qualificationId;
@override final  String? qualification;
@override final  String? subSpecialization;
@override final  int? experienceYears;
@override final  int? experienceLevelId;
@override final  String? expectedSalary;
 final  List<String>? _languages;
@override List<String>? get languages {
  final value = _languages;
  if (value == null) return null;
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _skills;
@override List<String>? get skills {
  final value = _skills;
  if (value == null) return null;
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? summary;
@override final  int? professionId;
 final  List<int>? _targetCountryIds;
@override List<int>? get targetCountryIds {
  final value = _targetCountryIds;
  if (value == null) return null;
  if (_targetCountryIds is EqualUnmodifiableListView) return _targetCountryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CandidateProfileUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateProfileUpdateRequestModelCopyWith<_CandidateProfileUpdateRequestModel> get copyWith => __$CandidateProfileUpdateRequestModelCopyWithImpl<_CandidateProfileUpdateRequestModel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateProfileUpdateRequestModel&&(identical(other.name, name) || other.name == name)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.genderId, genderId) || other.genderId == genderId)&&(identical(other.currentCountryId, currentCountryId) || other.currentCountryId == currentCountryId)&&(identical(other.qualificationId, qualificationId) || other.qualificationId == qualificationId)&&(identical(other.qualification, qualification) || other.qualification == qualification)&&(identical(other.subSpecialization, subSpecialization) || other.subSpecialization == subSpecialization)&&(identical(other.experienceYears, experienceYears) || other.experienceYears == experienceYears)&&(identical(other.experienceLevelId, experienceLevelId) || other.experienceLevelId == experienceLevelId)&&(identical(other.expectedSalary, expectedSalary) || other.expectedSalary == expectedSalary)&&const DeepCollectionEquality().equals(other.languages, _languages)&&const DeepCollectionEquality().equals(other.skills, _skills)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.professionId, professionId) || other.professionId == professionId)&&const DeepCollectionEquality().equals(other.targetCountryIds, _targetCountryIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,birthDate,genderId,currentCountryId,qualificationId,qualification,subSpecialization,experienceYears,experienceLevelId,expectedSalary,const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_skills),summary,professionId,const DeepCollectionEquality().hash(_targetCountryIds));
}

@override
String toString() {
    return 'CandidateProfileUpdateRequestModel(name: $name, birthDate: $birthDate, genderId: $genderId, currentCountryId: $currentCountryId, qualificationId: $qualificationId, qualification: $qualification, subSpecialization: $subSpecialization, experienceYears: $experienceYears, experienceLevelId: $experienceLevelId, expectedSalary: $expectedSalary, languages: $languages, skills: $skills, summary: $summary, professionId: $professionId, targetCountryIds: $targetCountryIds)';
}


}

/// @nodoc
abstract mixin class _$CandidateProfileUpdateRequestModelCopyWith<$Res> implements $CandidateProfileUpdateRequestModelCopyWith<$Res> {
  factory _$CandidateProfileUpdateRequestModelCopyWith(_CandidateProfileUpdateRequestModel value, $Res Function(_CandidateProfileUpdateRequestModel) _then) = __$CandidateProfileUpdateRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? birthDate, int? genderId, int? currentCountryId, int? qualificationId, String? qualification, String? subSpecialization, int? experienceYears, int? experienceLevelId, String? expectedSalary, List<String>? languages, List<String>? skills, String? summary, int? professionId, List<int>? targetCountryIds
});




}
/// @nodoc
class __$CandidateProfileUpdateRequestModelCopyWithImpl<$Res>
    implements _$CandidateProfileUpdateRequestModelCopyWith<$Res> {
  __$CandidateProfileUpdateRequestModelCopyWithImpl(this._self, this._then);

  final _CandidateProfileUpdateRequestModel _self;
  final $Res Function(_CandidateProfileUpdateRequestModel) _then;

/// Create a copy of CandidateProfileUpdateRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? birthDate = freezed,Object? genderId = freezed,Object? currentCountryId = freezed,Object? qualificationId = freezed,Object? qualification = freezed,Object? subSpecialization = freezed,Object? experienceYears = freezed,Object? experienceLevelId = freezed,Object? expectedSalary = freezed,Object? languages = freezed,Object? skills = freezed,Object? summary = freezed,Object? professionId = freezed,Object? targetCountryIds = freezed,}) {
  return _then(_CandidateProfileUpdateRequestModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,genderId: freezed == genderId ? _self.genderId : genderId // ignore: cast_nullable_to_non_nullable
as int?,currentCountryId: freezed == currentCountryId ? _self.currentCountryId : currentCountryId // ignore: cast_nullable_to_non_nullable
as int?,qualificationId: freezed == qualificationId ? _self.qualificationId : qualificationId // ignore: cast_nullable_to_non_nullable
as int?,qualification: freezed == qualification ? _self.qualification : qualification // ignore: cast_nullable_to_non_nullable
as String?,subSpecialization: freezed == subSpecialization ? _self.subSpecialization : subSpecialization // ignore: cast_nullable_to_non_nullable
as String?,experienceYears: freezed == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as int?,experienceLevelId: freezed == experienceLevelId ? _self.experienceLevelId : experienceLevelId // ignore: cast_nullable_to_non_nullable
as int?,expectedSalary: freezed == expectedSalary ? _self.expectedSalary : expectedSalary // ignore: cast_nullable_to_non_nullable
as String?,languages: freezed == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>?,skills: freezed == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,professionId: freezed == professionId ? _self.professionId : professionId // ignore: cast_nullable_to_non_nullable
as int?,targetCountryIds: freezed == targetCountryIds ? _self._targetCountryIds : targetCountryIds // ignore: cast_nullable_to_non_nullable
as List<int>?,
  ));
}


}

// dart format on
