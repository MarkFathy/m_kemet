// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_profile_detail_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateProfileDetailEntity {

 int? get id; String? get name; String? get email; String? get phone; String? get birthDate; int? get genderId; int? get currentCountryId; int? get qualificationId; String? get qualification; String? get subSpecialization; int? get experienceYears; int? get experienceLevelId; String? get expectedSalary; bool? get willingToTravel; List<String> get languages; List<String> get skills; String? get summary; int? get professionId; List<int> get targetCountryIds; List<CandidateDocumentEntity> get documents; String? get videoUrl; num? get completionPercentage; String? get status; bool? get canApply; String? get rejectionReason;
/// Create a copy of CandidateProfileDetailEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateProfileDetailEntityCopyWith<CandidateProfileDetailEntity> get copyWith => _$CandidateProfileDetailEntityCopyWithImpl<CandidateProfileDetailEntity>(this as CandidateProfileDetailEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateProfileDetailEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateProfileDetailEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.genderId, _this.genderId) || other.genderId == _this.genderId)&&(identical(other.currentCountryId, _this.currentCountryId) || other.currentCountryId == _this.currentCountryId)&&(identical(other.qualificationId, _this.qualificationId) || other.qualificationId == _this.qualificationId)&&(identical(other.qualification, _this.qualification) || other.qualification == _this.qualification)&&(identical(other.subSpecialization, _this.subSpecialization) || other.subSpecialization == _this.subSpecialization)&&(identical(other.experienceYears, _this.experienceYears) || other.experienceYears == _this.experienceYears)&&(identical(other.experienceLevelId, _this.experienceLevelId) || other.experienceLevelId == _this.experienceLevelId)&&(identical(other.expectedSalary, _this.expectedSalary) || other.expectedSalary == _this.expectedSalary)&&(identical(other.willingToTravel, _this.willingToTravel) || other.willingToTravel == _this.willingToTravel)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.professionId, _this.professionId) || other.professionId == _this.professionId)&&const DeepCollectionEquality().equals(other.targetCountryIds, _this.targetCountryIds)&&const DeepCollectionEquality().equals(other.documents, _this.documents)&&(identical(other.videoUrl, _this.videoUrl) || other.videoUrl == _this.videoUrl)&&(identical(other.completionPercentage, _this.completionPercentage) || other.completionPercentage == _this.completionPercentage)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.canApply, _this.canApply) || other.canApply == _this.canApply)&&(identical(other.rejectionReason, _this.rejectionReason) || other.rejectionReason == _this.rejectionReason));
}


@override
int get hashCode {
  final _this = this as CandidateProfileDetailEntity;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.email,_this.phone,_this.birthDate,_this.genderId,_this.currentCountryId,_this.qualificationId,_this.qualification,_this.subSpecialization,_this.experienceYears,_this.experienceLevelId,_this.expectedSalary,_this.willingToTravel,const DeepCollectionEquality().hash(_this.languages),const DeepCollectionEquality().hash(_this.skills),_this.summary,_this.professionId,const DeepCollectionEquality().hash(_this.targetCountryIds),const DeepCollectionEquality().hash(_this.documents),_this.videoUrl,_this.completionPercentage,_this.status,_this.canApply,_this.rejectionReason]);
}

@override
String toString() {
  final _this = this as CandidateProfileDetailEntity;
  return 'CandidateProfileDetailEntity(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, phone: ${_this.phone}, birthDate: ${_this.birthDate}, genderId: ${_this.genderId}, currentCountryId: ${_this.currentCountryId}, qualificationId: ${_this.qualificationId}, qualification: ${_this.qualification}, subSpecialization: ${_this.subSpecialization}, experienceYears: ${_this.experienceYears}, experienceLevelId: ${_this.experienceLevelId}, expectedSalary: ${_this.expectedSalary}, willingToTravel: ${_this.willingToTravel}, languages: ${_this.languages}, skills: ${_this.skills}, summary: ${_this.summary}, professionId: ${_this.professionId}, targetCountryIds: ${_this.targetCountryIds}, documents: ${_this.documents}, videoUrl: ${_this.videoUrl}, completionPercentage: ${_this.completionPercentage}, status: ${_this.status}, canApply: ${_this.canApply}, rejectionReason: ${_this.rejectionReason})';
}


}

/// @nodoc
abstract mixin class $CandidateProfileDetailEntityCopyWith<$Res>  {
  factory $CandidateProfileDetailEntityCopyWith(CandidateProfileDetailEntity value, $Res Function(CandidateProfileDetailEntity) _then) = _$CandidateProfileDetailEntityCopyWithImpl;
@useResult
$Res call({
 int? id, String? name, String? email, String? phone, String? birthDate, int? genderId, int? currentCountryId, int? qualificationId, String? qualification, String? subSpecialization, int? experienceYears, int? experienceLevelId, String? expectedSalary, bool? willingToTravel, List<String> languages, List<String> skills, String? summary, int? professionId, List<int> targetCountryIds, List<CandidateDocumentEntity> documents, String? videoUrl, num? completionPercentage, String? status, bool? canApply, String? rejectionReason
});




}
/// @nodoc
class _$CandidateProfileDetailEntityCopyWithImpl<$Res>
    implements $CandidateProfileDetailEntityCopyWith<$Res> {
  _$CandidateProfileDetailEntityCopyWithImpl(this._self, this._then);

  final CandidateProfileDetailEntity _self;
  final $Res Function(CandidateProfileDetailEntity) _then;

/// Create a copy of CandidateProfileDetailEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? email = freezed,Object? phone = freezed,Object? birthDate = freezed,Object? genderId = freezed,Object? currentCountryId = freezed,Object? qualificationId = freezed,Object? qualification = freezed,Object? subSpecialization = freezed,Object? experienceYears = freezed,Object? experienceLevelId = freezed,Object? expectedSalary = freezed,Object? willingToTravel = freezed,Object? languages = null,Object? skills = null,Object? summary = freezed,Object? professionId = freezed,Object? targetCountryIds = null,Object? documents = null,Object? videoUrl = freezed,Object? completionPercentage = freezed,Object? status = freezed,Object? canApply = freezed,Object? rejectionReason = freezed,}) {
  return _then(CandidateProfileDetailEntity(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,genderId: freezed == genderId ? _self.genderId : genderId // ignore: cast_nullable_to_non_nullable
as int?,currentCountryId: freezed == currentCountryId ? _self.currentCountryId : currentCountryId // ignore: cast_nullable_to_non_nullable
as int?,qualificationId: freezed == qualificationId ? _self.qualificationId : qualificationId // ignore: cast_nullable_to_non_nullable
as int?,qualification: freezed == qualification ? _self.qualification : qualification // ignore: cast_nullable_to_non_nullable
as String?,subSpecialization: freezed == subSpecialization ? _self.subSpecialization : subSpecialization // ignore: cast_nullable_to_non_nullable
as String?,experienceYears: freezed == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as int?,experienceLevelId: freezed == experienceLevelId ? _self.experienceLevelId : experienceLevelId // ignore: cast_nullable_to_non_nullable
as int?,expectedSalary: freezed == expectedSalary ? _self.expectedSalary : expectedSalary // ignore: cast_nullable_to_non_nullable
as String?,willingToTravel: freezed == willingToTravel ? _self.willingToTravel : willingToTravel // ignore: cast_nullable_to_non_nullable
as bool?,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,professionId: freezed == professionId ? _self.professionId : professionId // ignore: cast_nullable_to_non_nullable
as int?,targetCountryIds: null == targetCountryIds ? _self.targetCountryIds : targetCountryIds // ignore: cast_nullable_to_non_nullable
as List<int>,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<CandidateDocumentEntity>,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,completionPercentage: freezed == completionPercentage ? _self.completionPercentage : completionPercentage // ignore: cast_nullable_to_non_nullable
as num?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,canApply: freezed == canApply ? _self.canApply : canApply // ignore: cast_nullable_to_non_nullable
as bool?,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CandidateProfileDetailEntity].
extension CandidateProfileDetailEntityPatterns on CandidateProfileDetailEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateProfileDetailEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateProfileDetailEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateProfileDetailEntity value)  $default,){
final _that = this;
switch (_that) {
case _CandidateProfileDetailEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateProfileDetailEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateProfileDetailEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? name,  String? email,  String? phone,  String? birthDate,  int? genderId,  int? currentCountryId,  int? qualificationId,  String? qualification,  String? subSpecialization,  int? experienceYears,  int? experienceLevelId,  String? expectedSalary,  bool? willingToTravel,  List<String> languages,  List<String> skills,  String? summary,  int? professionId,  List<int> targetCountryIds,  List<CandidateDocumentEntity> documents,  String? videoUrl,  num? completionPercentage,  String? status,  bool? canApply,  String? rejectionReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateProfileDetailEntity() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.birthDate,_that.genderId,_that.currentCountryId,_that.qualificationId,_that.qualification,_that.subSpecialization,_that.experienceYears,_that.experienceLevelId,_that.expectedSalary,_that.willingToTravel,_that.languages,_that.skills,_that.summary,_that.professionId,_that.targetCountryIds,_that.documents,_that.videoUrl,_that.completionPercentage,_that.status,_that.canApply,_that.rejectionReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? name,  String? email,  String? phone,  String? birthDate,  int? genderId,  int? currentCountryId,  int? qualificationId,  String? qualification,  String? subSpecialization,  int? experienceYears,  int? experienceLevelId,  String? expectedSalary,  bool? willingToTravel,  List<String> languages,  List<String> skills,  String? summary,  int? professionId,  List<int> targetCountryIds,  List<CandidateDocumentEntity> documents,  String? videoUrl,  num? completionPercentage,  String? status,  bool? canApply,  String? rejectionReason)  $default,) {final _that = this;
switch (_that) {
case _CandidateProfileDetailEntity():
return $default(_that.id,_that.name,_that.email,_that.phone,_that.birthDate,_that.genderId,_that.currentCountryId,_that.qualificationId,_that.qualification,_that.subSpecialization,_that.experienceYears,_that.experienceLevelId,_that.expectedSalary,_that.willingToTravel,_that.languages,_that.skills,_that.summary,_that.professionId,_that.targetCountryIds,_that.documents,_that.videoUrl,_that.completionPercentage,_that.status,_that.canApply,_that.rejectionReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? name,  String? email,  String? phone,  String? birthDate,  int? genderId,  int? currentCountryId,  int? qualificationId,  String? qualification,  String? subSpecialization,  int? experienceYears,  int? experienceLevelId,  String? expectedSalary,  bool? willingToTravel,  List<String> languages,  List<String> skills,  String? summary,  int? professionId,  List<int> targetCountryIds,  List<CandidateDocumentEntity> documents,  String? videoUrl,  num? completionPercentage,  String? status,  bool? canApply,  String? rejectionReason)?  $default,) {final _that = this;
switch (_that) {
case _CandidateProfileDetailEntity() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.birthDate,_that.genderId,_that.currentCountryId,_that.qualificationId,_that.qualification,_that.subSpecialization,_that.experienceYears,_that.experienceLevelId,_that.expectedSalary,_that.willingToTravel,_that.languages,_that.skills,_that.summary,_that.professionId,_that.targetCountryIds,_that.documents,_that.videoUrl,_that.completionPercentage,_that.status,_that.canApply,_that.rejectionReason);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateProfileDetailEntity extends CandidateProfileDetailEntity {
  const _CandidateProfileDetailEntity({this.id, this.name, this.email, this.phone, this.birthDate, this.genderId, this.currentCountryId, this.qualificationId, this.qualification, this.subSpecialization, this.experienceYears, this.experienceLevelId, this.expectedSalary, this.willingToTravel,  List<String> languages = const <String>[],  List<String> skills = const <String>[], this.summary, this.professionId,  List<int> targetCountryIds = const <int>[],  List<CandidateDocumentEntity> documents = const <CandidateDocumentEntity>[], this.videoUrl, this.completionPercentage, this.status, this.canApply, this.rejectionReason}): _languages = languages,_skills = skills,_targetCountryIds = targetCountryIds,_documents = documents,super._();
  

@override final  int? id;
@override final  String? name;
@override final  String? email;
@override final  String? phone;
@override final  String? birthDate;
@override final  int? genderId;
@override final  int? currentCountryId;
@override final  int? qualificationId;
@override final  String? qualification;
@override final  String? subSpecialization;
@override final  int? experienceYears;
@override final  int? experienceLevelId;
@override final  String? expectedSalary;
@override final  bool? willingToTravel;
 final  List<String> _languages;
@override@JsonKey() List<String> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

 final  List<String> _skills;
@override@JsonKey() List<String> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

@override final  String? summary;
@override final  int? professionId;
 final  List<int> _targetCountryIds;
@override@JsonKey() List<int> get targetCountryIds {
  if (_targetCountryIds is EqualUnmodifiableListView) return _targetCountryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targetCountryIds);
}

 final  List<CandidateDocumentEntity> _documents;
@override@JsonKey() List<CandidateDocumentEntity> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

@override final  String? videoUrl;
@override final  num? completionPercentage;
@override final  String? status;
@override final  bool? canApply;
@override final  String? rejectionReason;

/// Create a copy of CandidateProfileDetailEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateProfileDetailEntityCopyWith<_CandidateProfileDetailEntity> get copyWith => __$CandidateProfileDetailEntityCopyWithImpl<_CandidateProfileDetailEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateProfileDetailEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.genderId, genderId) || other.genderId == genderId)&&(identical(other.currentCountryId, currentCountryId) || other.currentCountryId == currentCountryId)&&(identical(other.qualificationId, qualificationId) || other.qualificationId == qualificationId)&&(identical(other.qualification, qualification) || other.qualification == qualification)&&(identical(other.subSpecialization, subSpecialization) || other.subSpecialization == subSpecialization)&&(identical(other.experienceYears, experienceYears) || other.experienceYears == experienceYears)&&(identical(other.experienceLevelId, experienceLevelId) || other.experienceLevelId == experienceLevelId)&&(identical(other.expectedSalary, expectedSalary) || other.expectedSalary == expectedSalary)&&(identical(other.willingToTravel, willingToTravel) || other.willingToTravel == willingToTravel)&&const DeepCollectionEquality().equals(other.languages, _languages)&&const DeepCollectionEquality().equals(other.skills, _skills)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.professionId, professionId) || other.professionId == professionId)&&const DeepCollectionEquality().equals(other.targetCountryIds, _targetCountryIds)&&const DeepCollectionEquality().equals(other.documents, _documents)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.completionPercentage, completionPercentage) || other.completionPercentage == completionPercentage)&&(identical(other.status, status) || other.status == status)&&(identical(other.canApply, canApply) || other.canApply == canApply)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,email,phone,birthDate,genderId,currentCountryId,qualificationId,qualification,subSpecialization,experienceYears,experienceLevelId,expectedSalary,willingToTravel,const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_skills),summary,professionId,const DeepCollectionEquality().hash(_targetCountryIds),const DeepCollectionEquality().hash(_documents),videoUrl,completionPercentage,status,canApply,rejectionReason]);
}

@override
String toString() {
    return 'CandidateProfileDetailEntity(id: $id, name: $name, email: $email, phone: $phone, birthDate: $birthDate, genderId: $genderId, currentCountryId: $currentCountryId, qualificationId: $qualificationId, qualification: $qualification, subSpecialization: $subSpecialization, experienceYears: $experienceYears, experienceLevelId: $experienceLevelId, expectedSalary: $expectedSalary, willingToTravel: $willingToTravel, languages: $languages, skills: $skills, summary: $summary, professionId: $professionId, targetCountryIds: $targetCountryIds, documents: $documents, videoUrl: $videoUrl, completionPercentage: $completionPercentage, status: $status, canApply: $canApply, rejectionReason: $rejectionReason)';
}


}

/// @nodoc
abstract mixin class _$CandidateProfileDetailEntityCopyWith<$Res> implements $CandidateProfileDetailEntityCopyWith<$Res> {
  factory _$CandidateProfileDetailEntityCopyWith(_CandidateProfileDetailEntity value, $Res Function(_CandidateProfileDetailEntity) _then) = __$CandidateProfileDetailEntityCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? name, String? email, String? phone, String? birthDate, int? genderId, int? currentCountryId, int? qualificationId, String? qualification, String? subSpecialization, int? experienceYears, int? experienceLevelId, String? expectedSalary, bool? willingToTravel, List<String> languages, List<String> skills, String? summary, int? professionId, List<int> targetCountryIds, List<CandidateDocumentEntity> documents, String? videoUrl, num? completionPercentage, String? status, bool? canApply, String? rejectionReason
});




}
/// @nodoc
class __$CandidateProfileDetailEntityCopyWithImpl<$Res>
    implements _$CandidateProfileDetailEntityCopyWith<$Res> {
  __$CandidateProfileDetailEntityCopyWithImpl(this._self, this._then);

  final _CandidateProfileDetailEntity _self;
  final $Res Function(_CandidateProfileDetailEntity) _then;

/// Create a copy of CandidateProfileDetailEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? email = freezed,Object? phone = freezed,Object? birthDate = freezed,Object? genderId = freezed,Object? currentCountryId = freezed,Object? qualificationId = freezed,Object? qualification = freezed,Object? subSpecialization = freezed,Object? experienceYears = freezed,Object? experienceLevelId = freezed,Object? expectedSalary = freezed,Object? willingToTravel = freezed,Object? languages = null,Object? skills = null,Object? summary = freezed,Object? professionId = freezed,Object? targetCountryIds = null,Object? documents = null,Object? videoUrl = freezed,Object? completionPercentage = freezed,Object? status = freezed,Object? canApply = freezed,Object? rejectionReason = freezed,}) {
  return _then(_CandidateProfileDetailEntity(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,genderId: freezed == genderId ? _self.genderId : genderId // ignore: cast_nullable_to_non_nullable
as int?,currentCountryId: freezed == currentCountryId ? _self.currentCountryId : currentCountryId // ignore: cast_nullable_to_non_nullable
as int?,qualificationId: freezed == qualificationId ? _self.qualificationId : qualificationId // ignore: cast_nullable_to_non_nullable
as int?,qualification: freezed == qualification ? _self.qualification : qualification // ignore: cast_nullable_to_non_nullable
as String?,subSpecialization: freezed == subSpecialization ? _self.subSpecialization : subSpecialization // ignore: cast_nullable_to_non_nullable
as String?,experienceYears: freezed == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as int?,experienceLevelId: freezed == experienceLevelId ? _self.experienceLevelId : experienceLevelId // ignore: cast_nullable_to_non_nullable
as int?,expectedSalary: freezed == expectedSalary ? _self.expectedSalary : expectedSalary // ignore: cast_nullable_to_non_nullable
as String?,willingToTravel: freezed == willingToTravel ? _self.willingToTravel : willingToTravel // ignore: cast_nullable_to_non_nullable
as bool?,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,professionId: freezed == professionId ? _self.professionId : professionId // ignore: cast_nullable_to_non_nullable
as int?,targetCountryIds: null == targetCountryIds ? _self._targetCountryIds : targetCountryIds // ignore: cast_nullable_to_non_nullable
as List<int>,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<CandidateDocumentEntity>,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,completionPercentage: freezed == completionPercentage ? _self.completionPercentage : completionPercentage // ignore: cast_nullable_to_non_nullable
as num?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,canApply: freezed == canApply ? _self.canApply : canApply // ignore: cast_nullable_to_non_nullable
as bool?,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
