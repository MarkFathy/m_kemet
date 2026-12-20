// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateEntity {

 String get id; String get name; String get profession; String get experienceYears; String get qualification; String get languages; String get gender; int get age; String get currentCountry; String get targetCountries; bool get isValidPassport; bool get isVerified; bool get isSaved; bool get isContactRequested; String get contactRequestStatus; String get photoUrl; String get introVideoUrl; String get videoThumbnailUrl; String get cvUrl; String get expectedSalary; String get bio; int? get userId; int? get profileId; String get verificationBadge; String get professionWithExperience; String get currentCountryFlag; String get passportStatusLabel; List<String> get targetCountryNames; String get email; String get phone;
/// Create a copy of CandidateEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateEntityCopyWith<CandidateEntity> get copyWith => _$CandidateEntityCopyWithImpl<CandidateEntity>(this as CandidateEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.profession, _this.profession) || other.profession == _this.profession)&&(identical(other.experienceYears, _this.experienceYears) || other.experienceYears == _this.experienceYears)&&(identical(other.qualification, _this.qualification) || other.qualification == _this.qualification)&&(identical(other.languages, _this.languages) || other.languages == _this.languages)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.currentCountry, _this.currentCountry) || other.currentCountry == _this.currentCountry)&&(identical(other.targetCountries, _this.targetCountries) || other.targetCountries == _this.targetCountries)&&(identical(other.isValidPassport, _this.isValidPassport) || other.isValidPassport == _this.isValidPassport)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.isSaved, _this.isSaved) || other.isSaved == _this.isSaved)&&(identical(other.isContactRequested, _this.isContactRequested) || other.isContactRequested == _this.isContactRequested)&&(identical(other.contactRequestStatus, _this.contactRequestStatus) || other.contactRequestStatus == _this.contactRequestStatus)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.introVideoUrl, _this.introVideoUrl) || other.introVideoUrl == _this.introVideoUrl)&&(identical(other.videoThumbnailUrl, _this.videoThumbnailUrl) || other.videoThumbnailUrl == _this.videoThumbnailUrl)&&(identical(other.cvUrl, _this.cvUrl) || other.cvUrl == _this.cvUrl)&&(identical(other.expectedSalary, _this.expectedSalary) || other.expectedSalary == _this.expectedSalary)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.profileId, _this.profileId) || other.profileId == _this.profileId)&&(identical(other.verificationBadge, _this.verificationBadge) || other.verificationBadge == _this.verificationBadge)&&(identical(other.professionWithExperience, _this.professionWithExperience) || other.professionWithExperience == _this.professionWithExperience)&&(identical(other.currentCountryFlag, _this.currentCountryFlag) || other.currentCountryFlag == _this.currentCountryFlag)&&(identical(other.passportStatusLabel, _this.passportStatusLabel) || other.passportStatusLabel == _this.passportStatusLabel)&&const DeepCollectionEquality().equals(other.targetCountryNames, _this.targetCountryNames)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone));
}


@override
int get hashCode {
  final _this = this as CandidateEntity;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.profession,_this.experienceYears,_this.qualification,_this.languages,_this.gender,_this.age,_this.currentCountry,_this.targetCountries,_this.isValidPassport,_this.isVerified,_this.isSaved,_this.isContactRequested,_this.contactRequestStatus,_this.photoUrl,_this.introVideoUrl,_this.videoThumbnailUrl,_this.cvUrl,_this.expectedSalary,_this.bio,_this.userId,_this.profileId,_this.verificationBadge,_this.professionWithExperience,_this.currentCountryFlag,_this.passportStatusLabel,const DeepCollectionEquality().hash(_this.targetCountryNames),_this.email,_this.phone]);
}

@override
String toString() {
  final _this = this as CandidateEntity;
  return 'CandidateEntity(id: ${_this.id}, name: ${_this.name}, profession: ${_this.profession}, experienceYears: ${_this.experienceYears}, qualification: ${_this.qualification}, languages: ${_this.languages}, gender: ${_this.gender}, age: ${_this.age}, currentCountry: ${_this.currentCountry}, targetCountries: ${_this.targetCountries}, isValidPassport: ${_this.isValidPassport}, isVerified: ${_this.isVerified}, isSaved: ${_this.isSaved}, isContactRequested: ${_this.isContactRequested}, contactRequestStatus: ${_this.contactRequestStatus}, photoUrl: ${_this.photoUrl}, introVideoUrl: ${_this.introVideoUrl}, videoThumbnailUrl: ${_this.videoThumbnailUrl}, cvUrl: ${_this.cvUrl}, expectedSalary: ${_this.expectedSalary}, bio: ${_this.bio}, userId: ${_this.userId}, profileId: ${_this.profileId}, verificationBadge: ${_this.verificationBadge}, professionWithExperience: ${_this.professionWithExperience}, currentCountryFlag: ${_this.currentCountryFlag}, passportStatusLabel: ${_this.passportStatusLabel}, targetCountryNames: ${_this.targetCountryNames}, email: ${_this.email}, phone: ${_this.phone})';
}


}

/// @nodoc
abstract mixin class $CandidateEntityCopyWith<$Res>  {
  factory $CandidateEntityCopyWith(CandidateEntity value, $Res Function(CandidateEntity) _then) = _$CandidateEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String profession, String experienceYears, String qualification, String languages, String gender, int age, String currentCountry, String targetCountries, bool isValidPassport, bool isVerified, bool isSaved, bool isContactRequested, String contactRequestStatus, String photoUrl, String introVideoUrl, String videoThumbnailUrl, String cvUrl, String expectedSalary, String bio, int? userId, int? profileId, String verificationBadge, String professionWithExperience, String currentCountryFlag, String passportStatusLabel, List<String> targetCountryNames, String email, String phone
});




}
/// @nodoc
class _$CandidateEntityCopyWithImpl<$Res>
    implements $CandidateEntityCopyWith<$Res> {
  _$CandidateEntityCopyWithImpl(this._self, this._then);

  final CandidateEntity _self;
  final $Res Function(CandidateEntity) _then;

/// Create a copy of CandidateEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? profession = null,Object? experienceYears = null,Object? qualification = null,Object? languages = null,Object? gender = null,Object? age = null,Object? currentCountry = null,Object? targetCountries = null,Object? isValidPassport = null,Object? isVerified = null,Object? isSaved = null,Object? isContactRequested = null,Object? contactRequestStatus = null,Object? photoUrl = null,Object? introVideoUrl = null,Object? videoThumbnailUrl = null,Object? cvUrl = null,Object? expectedSalary = null,Object? bio = null,Object? userId = freezed,Object? profileId = freezed,Object? verificationBadge = null,Object? professionWithExperience = null,Object? currentCountryFlag = null,Object? passportStatusLabel = null,Object? targetCountryNames = null,Object? email = null,Object? phone = null,}) {
  return _then(CandidateEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profession: null == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String,experienceYears: null == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as String,qualification: null == qualification ? _self.qualification : qualification // ignore: cast_nullable_to_non_nullable
as String,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,currentCountry: null == currentCountry ? _self.currentCountry : currentCountry // ignore: cast_nullable_to_non_nullable
as String,targetCountries: null == targetCountries ? _self.targetCountries : targetCountries // ignore: cast_nullable_to_non_nullable
as String,isValidPassport: null == isValidPassport ? _self.isValidPassport : isValidPassport // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,isContactRequested: null == isContactRequested ? _self.isContactRequested : isContactRequested // ignore: cast_nullable_to_non_nullable
as bool,contactRequestStatus: null == contactRequestStatus ? _self.contactRequestStatus : contactRequestStatus // ignore: cast_nullable_to_non_nullable
as String,photoUrl: null == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String,introVideoUrl: null == introVideoUrl ? _self.introVideoUrl : introVideoUrl // ignore: cast_nullable_to_non_nullable
as String,videoThumbnailUrl: null == videoThumbnailUrl ? _self.videoThumbnailUrl : videoThumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,cvUrl: null == cvUrl ? _self.cvUrl : cvUrl // ignore: cast_nullable_to_non_nullable
as String,expectedSalary: null == expectedSalary ? _self.expectedSalary : expectedSalary // ignore: cast_nullable_to_non_nullable
as String,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,profileId: freezed == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as int?,verificationBadge: null == verificationBadge ? _self.verificationBadge : verificationBadge // ignore: cast_nullable_to_non_nullable
as String,professionWithExperience: null == professionWithExperience ? _self.professionWithExperience : professionWithExperience // ignore: cast_nullable_to_non_nullable
as String,currentCountryFlag: null == currentCountryFlag ? _self.currentCountryFlag : currentCountryFlag // ignore: cast_nullable_to_non_nullable
as String,passportStatusLabel: null == passportStatusLabel ? _self.passportStatusLabel : passportStatusLabel // ignore: cast_nullable_to_non_nullable
as String,targetCountryNames: null == targetCountryNames ? _self.targetCountryNames : targetCountryNames // ignore: cast_nullable_to_non_nullable
as List<String>,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CandidateEntity].
extension CandidateEntityPatterns on CandidateEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateEntity value)  $default,){
final _that = this;
switch (_that) {
case _CandidateEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String profession,  String experienceYears,  String qualification,  String languages,  String gender,  int age,  String currentCountry,  String targetCountries,  bool isValidPassport,  bool isVerified,  bool isSaved,  bool isContactRequested,  String contactRequestStatus,  String photoUrl,  String introVideoUrl,  String videoThumbnailUrl,  String cvUrl,  String expectedSalary,  String bio,  int? userId,  int? profileId,  String verificationBadge,  String professionWithExperience,  String currentCountryFlag,  String passportStatusLabel,  List<String> targetCountryNames,  String email,  String phone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateEntity() when $default != null:
return $default(_that.id,_that.name,_that.profession,_that.experienceYears,_that.qualification,_that.languages,_that.gender,_that.age,_that.currentCountry,_that.targetCountries,_that.isValidPassport,_that.isVerified,_that.isSaved,_that.isContactRequested,_that.contactRequestStatus,_that.photoUrl,_that.introVideoUrl,_that.videoThumbnailUrl,_that.cvUrl,_that.expectedSalary,_that.bio,_that.userId,_that.profileId,_that.verificationBadge,_that.professionWithExperience,_that.currentCountryFlag,_that.passportStatusLabel,_that.targetCountryNames,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String profession,  String experienceYears,  String qualification,  String languages,  String gender,  int age,  String currentCountry,  String targetCountries,  bool isValidPassport,  bool isVerified,  bool isSaved,  bool isContactRequested,  String contactRequestStatus,  String photoUrl,  String introVideoUrl,  String videoThumbnailUrl,  String cvUrl,  String expectedSalary,  String bio,  int? userId,  int? profileId,  String verificationBadge,  String professionWithExperience,  String currentCountryFlag,  String passportStatusLabel,  List<String> targetCountryNames,  String email,  String phone)  $default,) {final _that = this;
switch (_that) {
case _CandidateEntity():
return $default(_that.id,_that.name,_that.profession,_that.experienceYears,_that.qualification,_that.languages,_that.gender,_that.age,_that.currentCountry,_that.targetCountries,_that.isValidPassport,_that.isVerified,_that.isSaved,_that.isContactRequested,_that.contactRequestStatus,_that.photoUrl,_that.introVideoUrl,_that.videoThumbnailUrl,_that.cvUrl,_that.expectedSalary,_that.bio,_that.userId,_that.profileId,_that.verificationBadge,_that.professionWithExperience,_that.currentCountryFlag,_that.passportStatusLabel,_that.targetCountryNames,_that.email,_that.phone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String profession,  String experienceYears,  String qualification,  String languages,  String gender,  int age,  String currentCountry,  String targetCountries,  bool isValidPassport,  bool isVerified,  bool isSaved,  bool isContactRequested,  String contactRequestStatus,  String photoUrl,  String introVideoUrl,  String videoThumbnailUrl,  String cvUrl,  String expectedSalary,  String bio,  int? userId,  int? profileId,  String verificationBadge,  String professionWithExperience,  String currentCountryFlag,  String passportStatusLabel,  List<String> targetCountryNames,  String email,  String phone)?  $default,) {final _that = this;
switch (_that) {
case _CandidateEntity() when $default != null:
return $default(_that.id,_that.name,_that.profession,_that.experienceYears,_that.qualification,_that.languages,_that.gender,_that.age,_that.currentCountry,_that.targetCountries,_that.isValidPassport,_that.isVerified,_that.isSaved,_that.isContactRequested,_that.contactRequestStatus,_that.photoUrl,_that.introVideoUrl,_that.videoThumbnailUrl,_that.cvUrl,_that.expectedSalary,_that.bio,_that.userId,_that.profileId,_that.verificationBadge,_that.professionWithExperience,_that.currentCountryFlag,_that.passportStatusLabel,_that.targetCountryNames,_that.email,_that.phone);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateEntity implements CandidateEntity {
  const _CandidateEntity({required this.id, required this.name, required this.profession, this.experienceYears = '', this.qualification = '', this.languages = '', this.gender = '', this.age = 0, this.currentCountry = '', this.targetCountries = '', this.isValidPassport = false, this.isVerified = false, this.isSaved = false, this.isContactRequested = false, this.contactRequestStatus = '', this.photoUrl = '', this.introVideoUrl = '', this.videoThumbnailUrl = '', this.cvUrl = '', this.expectedSalary = '', this.bio = '', this.userId, this.profileId, this.verificationBadge = '', this.professionWithExperience = '', this.currentCountryFlag = '', this.passportStatusLabel = '',  List<String> targetCountryNames = const <String>[], this.email = '', this.phone = ''}): _targetCountryNames = targetCountryNames;
  

@override final  String id;
@override final  String name;
@override final  String profession;
@override@JsonKey() final  String experienceYears;
@override@JsonKey() final  String qualification;
@override@JsonKey() final  String languages;
@override@JsonKey() final  String gender;
@override@JsonKey() final  int age;
@override@JsonKey() final  String currentCountry;
@override@JsonKey() final  String targetCountries;
@override@JsonKey() final  bool isValidPassport;
@override@JsonKey() final  bool isVerified;
@override@JsonKey() final  bool isSaved;
@override@JsonKey() final  bool isContactRequested;
@override@JsonKey() final  String contactRequestStatus;
@override@JsonKey() final  String photoUrl;
@override@JsonKey() final  String introVideoUrl;
@override@JsonKey() final  String videoThumbnailUrl;
@override@JsonKey() final  String cvUrl;
@override@JsonKey() final  String expectedSalary;
@override@JsonKey() final  String bio;
@override final  int? userId;
@override final  int? profileId;
@override@JsonKey() final  String verificationBadge;
@override@JsonKey() final  String professionWithExperience;
@override@JsonKey() final  String currentCountryFlag;
@override@JsonKey() final  String passportStatusLabel;
 final  List<String> _targetCountryNames;
@override@JsonKey() List<String> get targetCountryNames {
  if (_targetCountryNames is EqualUnmodifiableListView) return _targetCountryNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targetCountryNames);
}

@override@JsonKey() final  String email;
@override@JsonKey() final  String phone;

/// Create a copy of CandidateEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateEntityCopyWith<_CandidateEntity> get copyWith => __$CandidateEntityCopyWithImpl<_CandidateEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.experienceYears, experienceYears) || other.experienceYears == experienceYears)&&(identical(other.qualification, qualification) || other.qualification == qualification)&&(identical(other.languages, languages) || other.languages == languages)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.age, age) || other.age == age)&&(identical(other.currentCountry, currentCountry) || other.currentCountry == currentCountry)&&(identical(other.targetCountries, targetCountries) || other.targetCountries == targetCountries)&&(identical(other.isValidPassport, isValidPassport) || other.isValidPassport == isValidPassport)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.isContactRequested, isContactRequested) || other.isContactRequested == isContactRequested)&&(identical(other.contactRequestStatus, contactRequestStatus) || other.contactRequestStatus == contactRequestStatus)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.introVideoUrl, introVideoUrl) || other.introVideoUrl == introVideoUrl)&&(identical(other.videoThumbnailUrl, videoThumbnailUrl) || other.videoThumbnailUrl == videoThumbnailUrl)&&(identical(other.cvUrl, cvUrl) || other.cvUrl == cvUrl)&&(identical(other.expectedSalary, expectedSalary) || other.expectedSalary == expectedSalary)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.profileId, profileId) || other.profileId == profileId)&&(identical(other.verificationBadge, verificationBadge) || other.verificationBadge == verificationBadge)&&(identical(other.professionWithExperience, professionWithExperience) || other.professionWithExperience == professionWithExperience)&&(identical(other.currentCountryFlag, currentCountryFlag) || other.currentCountryFlag == currentCountryFlag)&&(identical(other.passportStatusLabel, passportStatusLabel) || other.passportStatusLabel == passportStatusLabel)&&const DeepCollectionEquality().equals(other.targetCountryNames, _targetCountryNames)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,profession,experienceYears,qualification,languages,gender,age,currentCountry,targetCountries,isValidPassport,isVerified,isSaved,isContactRequested,contactRequestStatus,photoUrl,introVideoUrl,videoThumbnailUrl,cvUrl,expectedSalary,bio,userId,profileId,verificationBadge,professionWithExperience,currentCountryFlag,passportStatusLabel,const DeepCollectionEquality().hash(_targetCountryNames),email,phone]);
}

@override
String toString() {
    return 'CandidateEntity(id: $id, name: $name, profession: $profession, experienceYears: $experienceYears, qualification: $qualification, languages: $languages, gender: $gender, age: $age, currentCountry: $currentCountry, targetCountries: $targetCountries, isValidPassport: $isValidPassport, isVerified: $isVerified, isSaved: $isSaved, isContactRequested: $isContactRequested, contactRequestStatus: $contactRequestStatus, photoUrl: $photoUrl, introVideoUrl: $introVideoUrl, videoThumbnailUrl: $videoThumbnailUrl, cvUrl: $cvUrl, expectedSalary: $expectedSalary, bio: $bio, userId: $userId, profileId: $profileId, verificationBadge: $verificationBadge, professionWithExperience: $professionWithExperience, currentCountryFlag: $currentCountryFlag, passportStatusLabel: $passportStatusLabel, targetCountryNames: $targetCountryNames, email: $email, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$CandidateEntityCopyWith<$Res> implements $CandidateEntityCopyWith<$Res> {
  factory _$CandidateEntityCopyWith(_CandidateEntity value, $Res Function(_CandidateEntity) _then) = __$CandidateEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String profession, String experienceYears, String qualification, String languages, String gender, int age, String currentCountry, String targetCountries, bool isValidPassport, bool isVerified, bool isSaved, bool isContactRequested, String contactRequestStatus, String photoUrl, String introVideoUrl, String videoThumbnailUrl, String cvUrl, String expectedSalary, String bio, int? userId, int? profileId, String verificationBadge, String professionWithExperience, String currentCountryFlag, String passportStatusLabel, List<String> targetCountryNames, String email, String phone
});




}
/// @nodoc
class __$CandidateEntityCopyWithImpl<$Res>
    implements _$CandidateEntityCopyWith<$Res> {
  __$CandidateEntityCopyWithImpl(this._self, this._then);

  final _CandidateEntity _self;
  final $Res Function(_CandidateEntity) _then;

/// Create a copy of CandidateEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? profession = null,Object? experienceYears = null,Object? qualification = null,Object? languages = null,Object? gender = null,Object? age = null,Object? currentCountry = null,Object? targetCountries = null,Object? isValidPassport = null,Object? isVerified = null,Object? isSaved = null,Object? isContactRequested = null,Object? contactRequestStatus = null,Object? photoUrl = null,Object? introVideoUrl = null,Object? videoThumbnailUrl = null,Object? cvUrl = null,Object? expectedSalary = null,Object? bio = null,Object? userId = freezed,Object? profileId = freezed,Object? verificationBadge = null,Object? professionWithExperience = null,Object? currentCountryFlag = null,Object? passportStatusLabel = null,Object? targetCountryNames = null,Object? email = null,Object? phone = null,}) {
  return _then(_CandidateEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profession: null == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String,experienceYears: null == experienceYears ? _self.experienceYears : experienceYears // ignore: cast_nullable_to_non_nullable
as String,qualification: null == qualification ? _self.qualification : qualification // ignore: cast_nullable_to_non_nullable
as String,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,currentCountry: null == currentCountry ? _self.currentCountry : currentCountry // ignore: cast_nullable_to_non_nullable
as String,targetCountries: null == targetCountries ? _self.targetCountries : targetCountries // ignore: cast_nullable_to_non_nullable
as String,isValidPassport: null == isValidPassport ? _self.isValidPassport : isValidPassport // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,isContactRequested: null == isContactRequested ? _self.isContactRequested : isContactRequested // ignore: cast_nullable_to_non_nullable
as bool,contactRequestStatus: null == contactRequestStatus ? _self.contactRequestStatus : contactRequestStatus // ignore: cast_nullable_to_non_nullable
as String,photoUrl: null == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String,introVideoUrl: null == introVideoUrl ? _self.introVideoUrl : introVideoUrl // ignore: cast_nullable_to_non_nullable
as String,videoThumbnailUrl: null == videoThumbnailUrl ? _self.videoThumbnailUrl : videoThumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,cvUrl: null == cvUrl ? _self.cvUrl : cvUrl // ignore: cast_nullable_to_non_nullable
as String,expectedSalary: null == expectedSalary ? _self.expectedSalary : expectedSalary // ignore: cast_nullable_to_non_nullable
as String,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,profileId: freezed == profileId ? _self.profileId : profileId // ignore: cast_nullable_to_non_nullable
as int?,verificationBadge: null == verificationBadge ? _self.verificationBadge : verificationBadge // ignore: cast_nullable_to_non_nullable
as String,professionWithExperience: null == professionWithExperience ? _self.professionWithExperience : professionWithExperience // ignore: cast_nullable_to_non_nullable
as String,currentCountryFlag: null == currentCountryFlag ? _self.currentCountryFlag : currentCountryFlag // ignore: cast_nullable_to_non_nullable
as String,passportStatusLabel: null == passportStatusLabel ? _self.passportStatusLabel : passportStatusLabel // ignore: cast_nullable_to_non_nullable
as String,targetCountryNames: null == targetCountryNames ? _self._targetCountryNames : targetCountryNames // ignore: cast_nullable_to_non_nullable
as List<String>,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
