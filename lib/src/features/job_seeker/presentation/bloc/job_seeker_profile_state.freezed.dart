// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_seeker_profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobSeekerProfileState {

 LoadingStatus get lookupsStatus; LoadingStatus get profileFetchStatus; SubmissionStatus get submitStatus; IdentityDocumentChoice get identityDocumentChoice; List<ProfessionEntity> get professions; List<ExperienceLevelEntity> get experienceLevels; List<QualificationEntity> get qualifications; List<CountryEntity> get countries; List<GenderEntity> get genders; ProfessionEntity? get selectedProfession; ExperienceLevelEntity? get selectedExperienceLevel; QualificationEntity? get selectedQualification; CountryEntity? get selectedCurrentCountry; GenderEntity? get selectedGender; List<CountryEntity> get selectedTargetCountries; List<String> get languages; List<String> get skills; DocumentUploadStatus get personalPhotoStatus; DocumentUploadStatus get nationalIdStatus; DocumentUploadStatus get passportStatus; DocumentUploadStatus get cvStatus; DocumentUploadStatus get videoStatus; double get videoUploadProgress; CandidateDocumentEntity? get uploadedPersonalPhoto; CandidateDocumentEntity? get uploadedNationalId; CandidateDocumentEntity? get uploadedPassport; CandidateDocumentEntity? get uploadedCv; CandidateDocumentEntity? get uploadedVideo; String? get localPersonalPhotoPath; String? get localNationalIdPath; String? get localPassportPath; String? get localCvPath; String? get localVideoPath; CandidateProfileDetailEntity? get profileDetail; String? get errorMessage; String? get successMessage;
/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobSeekerProfileStateCopyWith<JobSeekerProfileState> get copyWith => _$JobSeekerProfileStateCopyWithImpl<JobSeekerProfileState>(this as JobSeekerProfileState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobSeekerProfileState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobSeekerProfileState&&(identical(other.lookupsStatus, _this.lookupsStatus) || other.lookupsStatus == _this.lookupsStatus)&&(identical(other.profileFetchStatus, _this.profileFetchStatus) || other.profileFetchStatus == _this.profileFetchStatus)&&(identical(other.submitStatus, _this.submitStatus) || other.submitStatus == _this.submitStatus)&&(identical(other.identityDocumentChoice, _this.identityDocumentChoice) || other.identityDocumentChoice == _this.identityDocumentChoice)&&const DeepCollectionEquality().equals(other.professions, _this.professions)&&const DeepCollectionEquality().equals(other.experienceLevels, _this.experienceLevels)&&const DeepCollectionEquality().equals(other.qualifications, _this.qualifications)&&const DeepCollectionEquality().equals(other.countries, _this.countries)&&const DeepCollectionEquality().equals(other.genders, _this.genders)&&(identical(other.selectedProfession, _this.selectedProfession) || other.selectedProfession == _this.selectedProfession)&&(identical(other.selectedExperienceLevel, _this.selectedExperienceLevel) || other.selectedExperienceLevel == _this.selectedExperienceLevel)&&(identical(other.selectedQualification, _this.selectedQualification) || other.selectedQualification == _this.selectedQualification)&&(identical(other.selectedCurrentCountry, _this.selectedCurrentCountry) || other.selectedCurrentCountry == _this.selectedCurrentCountry)&&(identical(other.selectedGender, _this.selectedGender) || other.selectedGender == _this.selectedGender)&&const DeepCollectionEquality().equals(other.selectedTargetCountries, _this.selectedTargetCountries)&&const DeepCollectionEquality().equals(other.languages, _this.languages)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&(identical(other.personalPhotoStatus, _this.personalPhotoStatus) || other.personalPhotoStatus == _this.personalPhotoStatus)&&(identical(other.nationalIdStatus, _this.nationalIdStatus) || other.nationalIdStatus == _this.nationalIdStatus)&&(identical(other.passportStatus, _this.passportStatus) || other.passportStatus == _this.passportStatus)&&(identical(other.cvStatus, _this.cvStatus) || other.cvStatus == _this.cvStatus)&&(identical(other.videoStatus, _this.videoStatus) || other.videoStatus == _this.videoStatus)&&(identical(other.videoUploadProgress, _this.videoUploadProgress) || other.videoUploadProgress == _this.videoUploadProgress)&&(identical(other.uploadedPersonalPhoto, _this.uploadedPersonalPhoto) || other.uploadedPersonalPhoto == _this.uploadedPersonalPhoto)&&(identical(other.uploadedNationalId, _this.uploadedNationalId) || other.uploadedNationalId == _this.uploadedNationalId)&&(identical(other.uploadedPassport, _this.uploadedPassport) || other.uploadedPassport == _this.uploadedPassport)&&(identical(other.uploadedCv, _this.uploadedCv) || other.uploadedCv == _this.uploadedCv)&&(identical(other.uploadedVideo, _this.uploadedVideo) || other.uploadedVideo == _this.uploadedVideo)&&(identical(other.localPersonalPhotoPath, _this.localPersonalPhotoPath) || other.localPersonalPhotoPath == _this.localPersonalPhotoPath)&&(identical(other.localNationalIdPath, _this.localNationalIdPath) || other.localNationalIdPath == _this.localNationalIdPath)&&(identical(other.localPassportPath, _this.localPassportPath) || other.localPassportPath == _this.localPassportPath)&&(identical(other.localCvPath, _this.localCvPath) || other.localCvPath == _this.localCvPath)&&(identical(other.localVideoPath, _this.localVideoPath) || other.localVideoPath == _this.localVideoPath)&&(identical(other.profileDetail, _this.profileDetail) || other.profileDetail == _this.profileDetail)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage)&&(identical(other.successMessage, _this.successMessage) || other.successMessage == _this.successMessage));
}


@override
int get hashCode {
  final _this = this as JobSeekerProfileState;
  return Object.hashAll([runtimeType,_this.lookupsStatus,_this.profileFetchStatus,_this.submitStatus,_this.identityDocumentChoice,const DeepCollectionEquality().hash(_this.professions),const DeepCollectionEquality().hash(_this.experienceLevels),const DeepCollectionEquality().hash(_this.qualifications),const DeepCollectionEquality().hash(_this.countries),const DeepCollectionEquality().hash(_this.genders),_this.selectedProfession,_this.selectedExperienceLevel,_this.selectedQualification,_this.selectedCurrentCountry,_this.selectedGender,const DeepCollectionEquality().hash(_this.selectedTargetCountries),const DeepCollectionEquality().hash(_this.languages),const DeepCollectionEquality().hash(_this.skills),_this.personalPhotoStatus,_this.nationalIdStatus,_this.passportStatus,_this.cvStatus,_this.videoStatus,_this.videoUploadProgress,_this.uploadedPersonalPhoto,_this.uploadedNationalId,_this.uploadedPassport,_this.uploadedCv,_this.uploadedVideo,_this.localPersonalPhotoPath,_this.localNationalIdPath,_this.localPassportPath,_this.localCvPath,_this.localVideoPath,_this.profileDetail,_this.errorMessage,_this.successMessage]);
}

@override
String toString() {
  final _this = this as JobSeekerProfileState;
  return 'JobSeekerProfileState(lookupsStatus: ${_this.lookupsStatus}, profileFetchStatus: ${_this.profileFetchStatus}, submitStatus: ${_this.submitStatus}, identityDocumentChoice: ${_this.identityDocumentChoice}, professions: ${_this.professions}, experienceLevels: ${_this.experienceLevels}, qualifications: ${_this.qualifications}, countries: ${_this.countries}, genders: ${_this.genders}, selectedProfession: ${_this.selectedProfession}, selectedExperienceLevel: ${_this.selectedExperienceLevel}, selectedQualification: ${_this.selectedQualification}, selectedCurrentCountry: ${_this.selectedCurrentCountry}, selectedGender: ${_this.selectedGender}, selectedTargetCountries: ${_this.selectedTargetCountries}, languages: ${_this.languages}, skills: ${_this.skills}, personalPhotoStatus: ${_this.personalPhotoStatus}, nationalIdStatus: ${_this.nationalIdStatus}, passportStatus: ${_this.passportStatus}, cvStatus: ${_this.cvStatus}, videoStatus: ${_this.videoStatus}, videoUploadProgress: ${_this.videoUploadProgress}, uploadedPersonalPhoto: ${_this.uploadedPersonalPhoto}, uploadedNationalId: ${_this.uploadedNationalId}, uploadedPassport: ${_this.uploadedPassport}, uploadedCv: ${_this.uploadedCv}, uploadedVideo: ${_this.uploadedVideo}, localPersonalPhotoPath: ${_this.localPersonalPhotoPath}, localNationalIdPath: ${_this.localNationalIdPath}, localPassportPath: ${_this.localPassportPath}, localCvPath: ${_this.localCvPath}, localVideoPath: ${_this.localVideoPath}, profileDetail: ${_this.profileDetail}, errorMessage: ${_this.errorMessage}, successMessage: ${_this.successMessage})';
}


}

/// @nodoc
abstract mixin class $JobSeekerProfileStateCopyWith<$Res>  {
  factory $JobSeekerProfileStateCopyWith(JobSeekerProfileState value, $Res Function(JobSeekerProfileState) _then) = _$JobSeekerProfileStateCopyWithImpl;
@useResult
$Res call({
 LoadingStatus lookupsStatus, LoadingStatus profileFetchStatus, SubmissionStatus submitStatus, IdentityDocumentChoice identityDocumentChoice, List<ProfessionEntity> professions, List<ExperienceLevelEntity> experienceLevels, List<QualificationEntity> qualifications, List<CountryEntity> countries, List<GenderEntity> genders, ProfessionEntity? selectedProfession, ExperienceLevelEntity? selectedExperienceLevel, QualificationEntity? selectedQualification, CountryEntity? selectedCurrentCountry, GenderEntity? selectedGender, List<CountryEntity> selectedTargetCountries, List<String> languages, List<String> skills, DocumentUploadStatus personalPhotoStatus, DocumentUploadStatus nationalIdStatus, DocumentUploadStatus passportStatus, DocumentUploadStatus cvStatus, DocumentUploadStatus videoStatus, double videoUploadProgress, CandidateDocumentEntity? uploadedPersonalPhoto, CandidateDocumentEntity? uploadedNationalId, CandidateDocumentEntity? uploadedPassport, CandidateDocumentEntity? uploadedCv, CandidateDocumentEntity? uploadedVideo, String? localPersonalPhotoPath, String? localNationalIdPath, String? localPassportPath, String? localCvPath, String? localVideoPath, CandidateProfileDetailEntity? profileDetail, String? errorMessage, String? successMessage
});


$ProfessionEntityCopyWith<$Res>? get selectedProfession;$ExperienceLevelEntityCopyWith<$Res>? get selectedExperienceLevel;$QualificationEntityCopyWith<$Res>? get selectedQualification;$CountryEntityCopyWith<$Res>? get selectedCurrentCountry;$GenderEntityCopyWith<$Res>? get selectedGender;$CandidateDocumentEntityCopyWith<$Res>? get uploadedPersonalPhoto;$CandidateDocumentEntityCopyWith<$Res>? get uploadedNationalId;$CandidateDocumentEntityCopyWith<$Res>? get uploadedPassport;$CandidateDocumentEntityCopyWith<$Res>? get uploadedCv;$CandidateDocumentEntityCopyWith<$Res>? get uploadedVideo;$CandidateProfileDetailEntityCopyWith<$Res>? get profileDetail;

}
/// @nodoc
class _$JobSeekerProfileStateCopyWithImpl<$Res>
    implements $JobSeekerProfileStateCopyWith<$Res> {
  _$JobSeekerProfileStateCopyWithImpl(this._self, this._then);

  final JobSeekerProfileState _self;
  final $Res Function(JobSeekerProfileState) _then;

/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lookupsStatus = null,Object? profileFetchStatus = null,Object? submitStatus = null,Object? identityDocumentChoice = null,Object? professions = null,Object? experienceLevels = null,Object? qualifications = null,Object? countries = null,Object? genders = null,Object? selectedProfession = freezed,Object? selectedExperienceLevel = freezed,Object? selectedQualification = freezed,Object? selectedCurrentCountry = freezed,Object? selectedGender = freezed,Object? selectedTargetCountries = null,Object? languages = null,Object? skills = null,Object? personalPhotoStatus = null,Object? nationalIdStatus = null,Object? passportStatus = null,Object? cvStatus = null,Object? videoStatus = null,Object? videoUploadProgress = null,Object? uploadedPersonalPhoto = freezed,Object? uploadedNationalId = freezed,Object? uploadedPassport = freezed,Object? uploadedCv = freezed,Object? uploadedVideo = freezed,Object? localPersonalPhotoPath = freezed,Object? localNationalIdPath = freezed,Object? localPassportPath = freezed,Object? localCvPath = freezed,Object? localVideoPath = freezed,Object? profileDetail = freezed,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(JobSeekerProfileState(
lookupsStatus: null == lookupsStatus ? _self.lookupsStatus : lookupsStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus,profileFetchStatus: null == profileFetchStatus ? _self.profileFetchStatus : profileFetchStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as SubmissionStatus,identityDocumentChoice: null == identityDocumentChoice ? _self.identityDocumentChoice : identityDocumentChoice // ignore: cast_nullable_to_non_nullable
as IdentityDocumentChoice,professions: null == professions ? _self.professions : professions // ignore: cast_nullable_to_non_nullable
as List<ProfessionEntity>,experienceLevels: null == experienceLevels ? _self.experienceLevels : experienceLevels // ignore: cast_nullable_to_non_nullable
as List<ExperienceLevelEntity>,qualifications: null == qualifications ? _self.qualifications : qualifications // ignore: cast_nullable_to_non_nullable
as List<QualificationEntity>,countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,genders: null == genders ? _self.genders : genders // ignore: cast_nullable_to_non_nullable
as List<GenderEntity>,selectedProfession: freezed == selectedProfession ? _self.selectedProfession : selectedProfession // ignore: cast_nullable_to_non_nullable
as ProfessionEntity?,selectedExperienceLevel: freezed == selectedExperienceLevel ? _self.selectedExperienceLevel : selectedExperienceLevel // ignore: cast_nullable_to_non_nullable
as ExperienceLevelEntity?,selectedQualification: freezed == selectedQualification ? _self.selectedQualification : selectedQualification // ignore: cast_nullable_to_non_nullable
as QualificationEntity?,selectedCurrentCountry: freezed == selectedCurrentCountry ? _self.selectedCurrentCountry : selectedCurrentCountry // ignore: cast_nullable_to_non_nullable
as CountryEntity?,selectedGender: freezed == selectedGender ? _self.selectedGender : selectedGender // ignore: cast_nullable_to_non_nullable
as GenderEntity?,selectedTargetCountries: null == selectedTargetCountries ? _self.selectedTargetCountries : selectedTargetCountries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,personalPhotoStatus: null == personalPhotoStatus ? _self.personalPhotoStatus : personalPhotoStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,nationalIdStatus: null == nationalIdStatus ? _self.nationalIdStatus : nationalIdStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,passportStatus: null == passportStatus ? _self.passportStatus : passportStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,cvStatus: null == cvStatus ? _self.cvStatus : cvStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,videoStatus: null == videoStatus ? _self.videoStatus : videoStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,videoUploadProgress: null == videoUploadProgress ? _self.videoUploadProgress : videoUploadProgress // ignore: cast_nullable_to_non_nullable
as double,uploadedPersonalPhoto: freezed == uploadedPersonalPhoto ? _self.uploadedPersonalPhoto : uploadedPersonalPhoto // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,uploadedNationalId: freezed == uploadedNationalId ? _self.uploadedNationalId : uploadedNationalId // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,uploadedPassport: freezed == uploadedPassport ? _self.uploadedPassport : uploadedPassport // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,uploadedCv: freezed == uploadedCv ? _self.uploadedCv : uploadedCv // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,uploadedVideo: freezed == uploadedVideo ? _self.uploadedVideo : uploadedVideo // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,localPersonalPhotoPath: freezed == localPersonalPhotoPath ? _self.localPersonalPhotoPath : localPersonalPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,localNationalIdPath: freezed == localNationalIdPath ? _self.localNationalIdPath : localNationalIdPath // ignore: cast_nullable_to_non_nullable
as String?,localPassportPath: freezed == localPassportPath ? _self.localPassportPath : localPassportPath // ignore: cast_nullable_to_non_nullable
as String?,localCvPath: freezed == localCvPath ? _self.localCvPath : localCvPath // ignore: cast_nullable_to_non_nullable
as String?,localVideoPath: freezed == localVideoPath ? _self.localVideoPath : localVideoPath // ignore: cast_nullable_to_non_nullable
as String?,profileDetail: freezed == profileDetail ? _self.profileDetail : profileDetail // ignore: cast_nullable_to_non_nullable
as CandidateProfileDetailEntity?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfessionEntityCopyWith<$Res>? get selectedProfession {
    if (_self.selectedProfession == null) {
    return null;
  }

  return $ProfessionEntityCopyWith<$Res>(_self.selectedProfession!, (value) {
    return _then(_self.copyWith(selectedProfession: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExperienceLevelEntityCopyWith<$Res>? get selectedExperienceLevel {
    if (_self.selectedExperienceLevel == null) {
    return null;
  }

  return $ExperienceLevelEntityCopyWith<$Res>(_self.selectedExperienceLevel!, (value) {
    return _then(_self.copyWith(selectedExperienceLevel: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QualificationEntityCopyWith<$Res>? get selectedQualification {
    if (_self.selectedQualification == null) {
    return null;
  }

  return $QualificationEntityCopyWith<$Res>(_self.selectedQualification!, (value) {
    return _then(_self.copyWith(selectedQualification: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CountryEntityCopyWith<$Res>? get selectedCurrentCountry {
    if (_self.selectedCurrentCountry == null) {
    return null;
  }

  return $CountryEntityCopyWith<$Res>(_self.selectedCurrentCountry!, (value) {
    return _then(_self.copyWith(selectedCurrentCountry: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GenderEntityCopyWith<$Res>? get selectedGender {
    if (_self.selectedGender == null) {
    return null;
  }

  return $GenderEntityCopyWith<$Res>(_self.selectedGender!, (value) {
    return _then(_self.copyWith(selectedGender: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedPersonalPhoto {
    if (_self.uploadedPersonalPhoto == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedPersonalPhoto!, (value) {
    return _then(_self.copyWith(uploadedPersonalPhoto: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedNationalId {
    if (_self.uploadedNationalId == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedNationalId!, (value) {
    return _then(_self.copyWith(uploadedNationalId: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedPassport {
    if (_self.uploadedPassport == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedPassport!, (value) {
    return _then(_self.copyWith(uploadedPassport: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedCv {
    if (_self.uploadedCv == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedCv!, (value) {
    return _then(_self.copyWith(uploadedCv: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedVideo {
    if (_self.uploadedVideo == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedVideo!, (value) {
    return _then(_self.copyWith(uploadedVideo: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateProfileDetailEntityCopyWith<$Res>? get profileDetail {
    if (_self.profileDetail == null) {
    return null;
  }

  return $CandidateProfileDetailEntityCopyWith<$Res>(_self.profileDetail!, (value) {
    return _then(_self.copyWith(profileDetail: value));
  });
}
}


/// Adds pattern-matching-related methods to [JobSeekerProfileState].
extension JobSeekerProfileStatePatterns on JobSeekerProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobSeekerProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobSeekerProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobSeekerProfileState value)  $default,){
final _that = this;
switch (_that) {
case _JobSeekerProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobSeekerProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _JobSeekerProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadingStatus lookupsStatus,  LoadingStatus profileFetchStatus,  SubmissionStatus submitStatus,  IdentityDocumentChoice identityDocumentChoice,  List<ProfessionEntity> professions,  List<ExperienceLevelEntity> experienceLevels,  List<QualificationEntity> qualifications,  List<CountryEntity> countries,  List<GenderEntity> genders,  ProfessionEntity? selectedProfession,  ExperienceLevelEntity? selectedExperienceLevel,  QualificationEntity? selectedQualification,  CountryEntity? selectedCurrentCountry,  GenderEntity? selectedGender,  List<CountryEntity> selectedTargetCountries,  List<String> languages,  List<String> skills,  DocumentUploadStatus personalPhotoStatus,  DocumentUploadStatus nationalIdStatus,  DocumentUploadStatus passportStatus,  DocumentUploadStatus cvStatus,  DocumentUploadStatus videoStatus,  double videoUploadProgress,  CandidateDocumentEntity? uploadedPersonalPhoto,  CandidateDocumentEntity? uploadedNationalId,  CandidateDocumentEntity? uploadedPassport,  CandidateDocumentEntity? uploadedCv,  CandidateDocumentEntity? uploadedVideo,  String? localPersonalPhotoPath,  String? localNationalIdPath,  String? localPassportPath,  String? localCvPath,  String? localVideoPath,  CandidateProfileDetailEntity? profileDetail,  String? errorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobSeekerProfileState() when $default != null:
return $default(_that.lookupsStatus,_that.profileFetchStatus,_that.submitStatus,_that.identityDocumentChoice,_that.professions,_that.experienceLevels,_that.qualifications,_that.countries,_that.genders,_that.selectedProfession,_that.selectedExperienceLevel,_that.selectedQualification,_that.selectedCurrentCountry,_that.selectedGender,_that.selectedTargetCountries,_that.languages,_that.skills,_that.personalPhotoStatus,_that.nationalIdStatus,_that.passportStatus,_that.cvStatus,_that.videoStatus,_that.videoUploadProgress,_that.uploadedPersonalPhoto,_that.uploadedNationalId,_that.uploadedPassport,_that.uploadedCv,_that.uploadedVideo,_that.localPersonalPhotoPath,_that.localNationalIdPath,_that.localPassportPath,_that.localCvPath,_that.localVideoPath,_that.profileDetail,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadingStatus lookupsStatus,  LoadingStatus profileFetchStatus,  SubmissionStatus submitStatus,  IdentityDocumentChoice identityDocumentChoice,  List<ProfessionEntity> professions,  List<ExperienceLevelEntity> experienceLevels,  List<QualificationEntity> qualifications,  List<CountryEntity> countries,  List<GenderEntity> genders,  ProfessionEntity? selectedProfession,  ExperienceLevelEntity? selectedExperienceLevel,  QualificationEntity? selectedQualification,  CountryEntity? selectedCurrentCountry,  GenderEntity? selectedGender,  List<CountryEntity> selectedTargetCountries,  List<String> languages,  List<String> skills,  DocumentUploadStatus personalPhotoStatus,  DocumentUploadStatus nationalIdStatus,  DocumentUploadStatus passportStatus,  DocumentUploadStatus cvStatus,  DocumentUploadStatus videoStatus,  double videoUploadProgress,  CandidateDocumentEntity? uploadedPersonalPhoto,  CandidateDocumentEntity? uploadedNationalId,  CandidateDocumentEntity? uploadedPassport,  CandidateDocumentEntity? uploadedCv,  CandidateDocumentEntity? uploadedVideo,  String? localPersonalPhotoPath,  String? localNationalIdPath,  String? localPassportPath,  String? localCvPath,  String? localVideoPath,  CandidateProfileDetailEntity? profileDetail,  String? errorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _JobSeekerProfileState():
return $default(_that.lookupsStatus,_that.profileFetchStatus,_that.submitStatus,_that.identityDocumentChoice,_that.professions,_that.experienceLevels,_that.qualifications,_that.countries,_that.genders,_that.selectedProfession,_that.selectedExperienceLevel,_that.selectedQualification,_that.selectedCurrentCountry,_that.selectedGender,_that.selectedTargetCountries,_that.languages,_that.skills,_that.personalPhotoStatus,_that.nationalIdStatus,_that.passportStatus,_that.cvStatus,_that.videoStatus,_that.videoUploadProgress,_that.uploadedPersonalPhoto,_that.uploadedNationalId,_that.uploadedPassport,_that.uploadedCv,_that.uploadedVideo,_that.localPersonalPhotoPath,_that.localNationalIdPath,_that.localPassportPath,_that.localCvPath,_that.localVideoPath,_that.profileDetail,_that.errorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadingStatus lookupsStatus,  LoadingStatus profileFetchStatus,  SubmissionStatus submitStatus,  IdentityDocumentChoice identityDocumentChoice,  List<ProfessionEntity> professions,  List<ExperienceLevelEntity> experienceLevels,  List<QualificationEntity> qualifications,  List<CountryEntity> countries,  List<GenderEntity> genders,  ProfessionEntity? selectedProfession,  ExperienceLevelEntity? selectedExperienceLevel,  QualificationEntity? selectedQualification,  CountryEntity? selectedCurrentCountry,  GenderEntity? selectedGender,  List<CountryEntity> selectedTargetCountries,  List<String> languages,  List<String> skills,  DocumentUploadStatus personalPhotoStatus,  DocumentUploadStatus nationalIdStatus,  DocumentUploadStatus passportStatus,  DocumentUploadStatus cvStatus,  DocumentUploadStatus videoStatus,  double videoUploadProgress,  CandidateDocumentEntity? uploadedPersonalPhoto,  CandidateDocumentEntity? uploadedNationalId,  CandidateDocumentEntity? uploadedPassport,  CandidateDocumentEntity? uploadedCv,  CandidateDocumentEntity? uploadedVideo,  String? localPersonalPhotoPath,  String? localNationalIdPath,  String? localPassportPath,  String? localCvPath,  String? localVideoPath,  CandidateProfileDetailEntity? profileDetail,  String? errorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _JobSeekerProfileState() when $default != null:
return $default(_that.lookupsStatus,_that.profileFetchStatus,_that.submitStatus,_that.identityDocumentChoice,_that.professions,_that.experienceLevels,_that.qualifications,_that.countries,_that.genders,_that.selectedProfession,_that.selectedExperienceLevel,_that.selectedQualification,_that.selectedCurrentCountry,_that.selectedGender,_that.selectedTargetCountries,_that.languages,_that.skills,_that.personalPhotoStatus,_that.nationalIdStatus,_that.passportStatus,_that.cvStatus,_that.videoStatus,_that.videoUploadProgress,_that.uploadedPersonalPhoto,_that.uploadedNationalId,_that.uploadedPassport,_that.uploadedCv,_that.uploadedVideo,_that.localPersonalPhotoPath,_that.localNationalIdPath,_that.localPassportPath,_that.localCvPath,_that.localVideoPath,_that.profileDetail,_that.errorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _JobSeekerProfileState extends JobSeekerProfileState {
  const _JobSeekerProfileState({this.lookupsStatus = LoadingStatus.initial, this.profileFetchStatus = LoadingStatus.initial, this.submitStatus = SubmissionStatus.initial, this.identityDocumentChoice = IdentityDocumentChoice.nationalId,  List<ProfessionEntity> professions = const <ProfessionEntity>[],  List<ExperienceLevelEntity> experienceLevels = const <ExperienceLevelEntity>[],  List<QualificationEntity> qualifications = const <QualificationEntity>[],  List<CountryEntity> countries = const <CountryEntity>[],  List<GenderEntity> genders = const <GenderEntity>[], this.selectedProfession, this.selectedExperienceLevel, this.selectedQualification, this.selectedCurrentCountry, this.selectedGender,  List<CountryEntity> selectedTargetCountries = const <CountryEntity>[],  List<String> languages = const <String>[],  List<String> skills = const <String>[], this.personalPhotoStatus = DocumentUploadStatus.initial, this.nationalIdStatus = DocumentUploadStatus.initial, this.passportStatus = DocumentUploadStatus.initial, this.cvStatus = DocumentUploadStatus.initial, this.videoStatus = DocumentUploadStatus.initial, this.videoUploadProgress = 0.0, this.uploadedPersonalPhoto, this.uploadedNationalId, this.uploadedPassport, this.uploadedCv, this.uploadedVideo, this.localPersonalPhotoPath, this.localNationalIdPath, this.localPassportPath, this.localCvPath, this.localVideoPath, this.profileDetail, this.errorMessage, this.successMessage}): _professions = professions,_experienceLevels = experienceLevels,_qualifications = qualifications,_countries = countries,_genders = genders,_selectedTargetCountries = selectedTargetCountries,_languages = languages,_skills = skills,super._();
  

@override@JsonKey() final  LoadingStatus lookupsStatus;
@override@JsonKey() final  LoadingStatus profileFetchStatus;
@override@JsonKey() final  SubmissionStatus submitStatus;
@override@JsonKey() final  IdentityDocumentChoice identityDocumentChoice;
 final  List<ProfessionEntity> _professions;
@override@JsonKey() List<ProfessionEntity> get professions {
  if (_professions is EqualUnmodifiableListView) return _professions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_professions);
}

 final  List<ExperienceLevelEntity> _experienceLevels;
@override@JsonKey() List<ExperienceLevelEntity> get experienceLevels {
  if (_experienceLevels is EqualUnmodifiableListView) return _experienceLevels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_experienceLevels);
}

 final  List<QualificationEntity> _qualifications;
@override@JsonKey() List<QualificationEntity> get qualifications {
  if (_qualifications is EqualUnmodifiableListView) return _qualifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_qualifications);
}

 final  List<CountryEntity> _countries;
@override@JsonKey() List<CountryEntity> get countries {
  if (_countries is EqualUnmodifiableListView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countries);
}

 final  List<GenderEntity> _genders;
@override@JsonKey() List<GenderEntity> get genders {
  if (_genders is EqualUnmodifiableListView) return _genders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_genders);
}

@override final  ProfessionEntity? selectedProfession;
@override final  ExperienceLevelEntity? selectedExperienceLevel;
@override final  QualificationEntity? selectedQualification;
@override final  CountryEntity? selectedCurrentCountry;
@override final  GenderEntity? selectedGender;
 final  List<CountryEntity> _selectedTargetCountries;
@override@JsonKey() List<CountryEntity> get selectedTargetCountries {
  if (_selectedTargetCountries is EqualUnmodifiableListView) return _selectedTargetCountries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedTargetCountries);
}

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

@override@JsonKey() final  DocumentUploadStatus personalPhotoStatus;
@override@JsonKey() final  DocumentUploadStatus nationalIdStatus;
@override@JsonKey() final  DocumentUploadStatus passportStatus;
@override@JsonKey() final  DocumentUploadStatus cvStatus;
@override@JsonKey() final  DocumentUploadStatus videoStatus;
@override@JsonKey() final  double videoUploadProgress;
@override final  CandidateDocumentEntity? uploadedPersonalPhoto;
@override final  CandidateDocumentEntity? uploadedNationalId;
@override final  CandidateDocumentEntity? uploadedPassport;
@override final  CandidateDocumentEntity? uploadedCv;
@override final  CandidateDocumentEntity? uploadedVideo;
@override final  String? localPersonalPhotoPath;
@override final  String? localNationalIdPath;
@override final  String? localPassportPath;
@override final  String? localCvPath;
@override final  String? localVideoPath;
@override final  CandidateProfileDetailEntity? profileDetail;
@override final  String? errorMessage;
@override final  String? successMessage;

/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobSeekerProfileStateCopyWith<_JobSeekerProfileState> get copyWith => __$JobSeekerProfileStateCopyWithImpl<_JobSeekerProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobSeekerProfileState&&(identical(other.lookupsStatus, lookupsStatus) || other.lookupsStatus == lookupsStatus)&&(identical(other.profileFetchStatus, profileFetchStatus) || other.profileFetchStatus == profileFetchStatus)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.identityDocumentChoice, identityDocumentChoice) || other.identityDocumentChoice == identityDocumentChoice)&&const DeepCollectionEquality().equals(other.professions, _professions)&&const DeepCollectionEquality().equals(other.experienceLevels, _experienceLevels)&&const DeepCollectionEquality().equals(other.qualifications, _qualifications)&&const DeepCollectionEquality().equals(other.countries, _countries)&&const DeepCollectionEquality().equals(other.genders, _genders)&&(identical(other.selectedProfession, selectedProfession) || other.selectedProfession == selectedProfession)&&(identical(other.selectedExperienceLevel, selectedExperienceLevel) || other.selectedExperienceLevel == selectedExperienceLevel)&&(identical(other.selectedQualification, selectedQualification) || other.selectedQualification == selectedQualification)&&(identical(other.selectedCurrentCountry, selectedCurrentCountry) || other.selectedCurrentCountry == selectedCurrentCountry)&&(identical(other.selectedGender, selectedGender) || other.selectedGender == selectedGender)&&const DeepCollectionEquality().equals(other.selectedTargetCountries, _selectedTargetCountries)&&const DeepCollectionEquality().equals(other.languages, _languages)&&const DeepCollectionEquality().equals(other.skills, _skills)&&(identical(other.personalPhotoStatus, personalPhotoStatus) || other.personalPhotoStatus == personalPhotoStatus)&&(identical(other.nationalIdStatus, nationalIdStatus) || other.nationalIdStatus == nationalIdStatus)&&(identical(other.passportStatus, passportStatus) || other.passportStatus == passportStatus)&&(identical(other.cvStatus, cvStatus) || other.cvStatus == cvStatus)&&(identical(other.videoStatus, videoStatus) || other.videoStatus == videoStatus)&&(identical(other.videoUploadProgress, videoUploadProgress) || other.videoUploadProgress == videoUploadProgress)&&(identical(other.uploadedPersonalPhoto, uploadedPersonalPhoto) || other.uploadedPersonalPhoto == uploadedPersonalPhoto)&&(identical(other.uploadedNationalId, uploadedNationalId) || other.uploadedNationalId == uploadedNationalId)&&(identical(other.uploadedPassport, uploadedPassport) || other.uploadedPassport == uploadedPassport)&&(identical(other.uploadedCv, uploadedCv) || other.uploadedCv == uploadedCv)&&(identical(other.uploadedVideo, uploadedVideo) || other.uploadedVideo == uploadedVideo)&&(identical(other.localPersonalPhotoPath, localPersonalPhotoPath) || other.localPersonalPhotoPath == localPersonalPhotoPath)&&(identical(other.localNationalIdPath, localNationalIdPath) || other.localNationalIdPath == localNationalIdPath)&&(identical(other.localPassportPath, localPassportPath) || other.localPassportPath == localPassportPath)&&(identical(other.localCvPath, localCvPath) || other.localCvPath == localCvPath)&&(identical(other.localVideoPath, localVideoPath) || other.localVideoPath == localVideoPath)&&(identical(other.profileDetail, profileDetail) || other.profileDetail == profileDetail)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,lookupsStatus,profileFetchStatus,submitStatus,identityDocumentChoice,const DeepCollectionEquality().hash(_professions),const DeepCollectionEquality().hash(_experienceLevels),const DeepCollectionEquality().hash(_qualifications),const DeepCollectionEquality().hash(_countries),const DeepCollectionEquality().hash(_genders),selectedProfession,selectedExperienceLevel,selectedQualification,selectedCurrentCountry,selectedGender,const DeepCollectionEquality().hash(_selectedTargetCountries),const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_skills),personalPhotoStatus,nationalIdStatus,passportStatus,cvStatus,videoStatus,videoUploadProgress,uploadedPersonalPhoto,uploadedNationalId,uploadedPassport,uploadedCv,uploadedVideo,localPersonalPhotoPath,localNationalIdPath,localPassportPath,localCvPath,localVideoPath,profileDetail,errorMessage,successMessage]);
}

@override
String toString() {
    return 'JobSeekerProfileState(lookupsStatus: $lookupsStatus, profileFetchStatus: $profileFetchStatus, submitStatus: $submitStatus, identityDocumentChoice: $identityDocumentChoice, professions: $professions, experienceLevels: $experienceLevels, qualifications: $qualifications, countries: $countries, genders: $genders, selectedProfession: $selectedProfession, selectedExperienceLevel: $selectedExperienceLevel, selectedQualification: $selectedQualification, selectedCurrentCountry: $selectedCurrentCountry, selectedGender: $selectedGender, selectedTargetCountries: $selectedTargetCountries, languages: $languages, skills: $skills, personalPhotoStatus: $personalPhotoStatus, nationalIdStatus: $nationalIdStatus, passportStatus: $passportStatus, cvStatus: $cvStatus, videoStatus: $videoStatus, videoUploadProgress: $videoUploadProgress, uploadedPersonalPhoto: $uploadedPersonalPhoto, uploadedNationalId: $uploadedNationalId, uploadedPassport: $uploadedPassport, uploadedCv: $uploadedCv, uploadedVideo: $uploadedVideo, localPersonalPhotoPath: $localPersonalPhotoPath, localNationalIdPath: $localNationalIdPath, localPassportPath: $localPassportPath, localCvPath: $localCvPath, localVideoPath: $localVideoPath, profileDetail: $profileDetail, errorMessage: $errorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$JobSeekerProfileStateCopyWith<$Res> implements $JobSeekerProfileStateCopyWith<$Res> {
  factory _$JobSeekerProfileStateCopyWith(_JobSeekerProfileState value, $Res Function(_JobSeekerProfileState) _then) = __$JobSeekerProfileStateCopyWithImpl;
@override @useResult
$Res call({
 LoadingStatus lookupsStatus, LoadingStatus profileFetchStatus, SubmissionStatus submitStatus, IdentityDocumentChoice identityDocumentChoice, List<ProfessionEntity> professions, List<ExperienceLevelEntity> experienceLevels, List<QualificationEntity> qualifications, List<CountryEntity> countries, List<GenderEntity> genders, ProfessionEntity? selectedProfession, ExperienceLevelEntity? selectedExperienceLevel, QualificationEntity? selectedQualification, CountryEntity? selectedCurrentCountry, GenderEntity? selectedGender, List<CountryEntity> selectedTargetCountries, List<String> languages, List<String> skills, DocumentUploadStatus personalPhotoStatus, DocumentUploadStatus nationalIdStatus, DocumentUploadStatus passportStatus, DocumentUploadStatus cvStatus, DocumentUploadStatus videoStatus, double videoUploadProgress, CandidateDocumentEntity? uploadedPersonalPhoto, CandidateDocumentEntity? uploadedNationalId, CandidateDocumentEntity? uploadedPassport, CandidateDocumentEntity? uploadedCv, CandidateDocumentEntity? uploadedVideo, String? localPersonalPhotoPath, String? localNationalIdPath, String? localPassportPath, String? localCvPath, String? localVideoPath, CandidateProfileDetailEntity? profileDetail, String? errorMessage, String? successMessage
});


@override $ProfessionEntityCopyWith<$Res>? get selectedProfession;@override $ExperienceLevelEntityCopyWith<$Res>? get selectedExperienceLevel;@override $QualificationEntityCopyWith<$Res>? get selectedQualification;@override $CountryEntityCopyWith<$Res>? get selectedCurrentCountry;@override $GenderEntityCopyWith<$Res>? get selectedGender;@override $CandidateDocumentEntityCopyWith<$Res>? get uploadedPersonalPhoto;@override $CandidateDocumentEntityCopyWith<$Res>? get uploadedNationalId;@override $CandidateDocumentEntityCopyWith<$Res>? get uploadedPassport;@override $CandidateDocumentEntityCopyWith<$Res>? get uploadedCv;@override $CandidateDocumentEntityCopyWith<$Res>? get uploadedVideo;@override $CandidateProfileDetailEntityCopyWith<$Res>? get profileDetail;

}
/// @nodoc
class __$JobSeekerProfileStateCopyWithImpl<$Res>
    implements _$JobSeekerProfileStateCopyWith<$Res> {
  __$JobSeekerProfileStateCopyWithImpl(this._self, this._then);

  final _JobSeekerProfileState _self;
  final $Res Function(_JobSeekerProfileState) _then;

/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lookupsStatus = null,Object? profileFetchStatus = null,Object? submitStatus = null,Object? identityDocumentChoice = null,Object? professions = null,Object? experienceLevels = null,Object? qualifications = null,Object? countries = null,Object? genders = null,Object? selectedProfession = freezed,Object? selectedExperienceLevel = freezed,Object? selectedQualification = freezed,Object? selectedCurrentCountry = freezed,Object? selectedGender = freezed,Object? selectedTargetCountries = null,Object? languages = null,Object? skills = null,Object? personalPhotoStatus = null,Object? nationalIdStatus = null,Object? passportStatus = null,Object? cvStatus = null,Object? videoStatus = null,Object? videoUploadProgress = null,Object? uploadedPersonalPhoto = freezed,Object? uploadedNationalId = freezed,Object? uploadedPassport = freezed,Object? uploadedCv = freezed,Object? uploadedVideo = freezed,Object? localPersonalPhotoPath = freezed,Object? localNationalIdPath = freezed,Object? localPassportPath = freezed,Object? localCvPath = freezed,Object? localVideoPath = freezed,Object? profileDetail = freezed,Object? errorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_JobSeekerProfileState(
lookupsStatus: null == lookupsStatus ? _self.lookupsStatus : lookupsStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus,profileFetchStatus: null == profileFetchStatus ? _self.profileFetchStatus : profileFetchStatus // ignore: cast_nullable_to_non_nullable
as LoadingStatus,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as SubmissionStatus,identityDocumentChoice: null == identityDocumentChoice ? _self.identityDocumentChoice : identityDocumentChoice // ignore: cast_nullable_to_non_nullable
as IdentityDocumentChoice,professions: null == professions ? _self._professions : professions // ignore: cast_nullable_to_non_nullable
as List<ProfessionEntity>,experienceLevels: null == experienceLevels ? _self._experienceLevels : experienceLevels // ignore: cast_nullable_to_non_nullable
as List<ExperienceLevelEntity>,qualifications: null == qualifications ? _self._qualifications : qualifications // ignore: cast_nullable_to_non_nullable
as List<QualificationEntity>,countries: null == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,genders: null == genders ? _self._genders : genders // ignore: cast_nullable_to_non_nullable
as List<GenderEntity>,selectedProfession: freezed == selectedProfession ? _self.selectedProfession : selectedProfession // ignore: cast_nullable_to_non_nullable
as ProfessionEntity?,selectedExperienceLevel: freezed == selectedExperienceLevel ? _self.selectedExperienceLevel : selectedExperienceLevel // ignore: cast_nullable_to_non_nullable
as ExperienceLevelEntity?,selectedQualification: freezed == selectedQualification ? _self.selectedQualification : selectedQualification // ignore: cast_nullable_to_non_nullable
as QualificationEntity?,selectedCurrentCountry: freezed == selectedCurrentCountry ? _self.selectedCurrentCountry : selectedCurrentCountry // ignore: cast_nullable_to_non_nullable
as CountryEntity?,selectedGender: freezed == selectedGender ? _self.selectedGender : selectedGender // ignore: cast_nullable_to_non_nullable
as GenderEntity?,selectedTargetCountries: null == selectedTargetCountries ? _self._selectedTargetCountries : selectedTargetCountries // ignore: cast_nullable_to_non_nullable
as List<CountryEntity>,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,personalPhotoStatus: null == personalPhotoStatus ? _self.personalPhotoStatus : personalPhotoStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,nationalIdStatus: null == nationalIdStatus ? _self.nationalIdStatus : nationalIdStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,passportStatus: null == passportStatus ? _self.passportStatus : passportStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,cvStatus: null == cvStatus ? _self.cvStatus : cvStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,videoStatus: null == videoStatus ? _self.videoStatus : videoStatus // ignore: cast_nullable_to_non_nullable
as DocumentUploadStatus,videoUploadProgress: null == videoUploadProgress ? _self.videoUploadProgress : videoUploadProgress // ignore: cast_nullable_to_non_nullable
as double,uploadedPersonalPhoto: freezed == uploadedPersonalPhoto ? _self.uploadedPersonalPhoto : uploadedPersonalPhoto // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,uploadedNationalId: freezed == uploadedNationalId ? _self.uploadedNationalId : uploadedNationalId // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,uploadedPassport: freezed == uploadedPassport ? _self.uploadedPassport : uploadedPassport // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,uploadedCv: freezed == uploadedCv ? _self.uploadedCv : uploadedCv // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,uploadedVideo: freezed == uploadedVideo ? _self.uploadedVideo : uploadedVideo // ignore: cast_nullable_to_non_nullable
as CandidateDocumentEntity?,localPersonalPhotoPath: freezed == localPersonalPhotoPath ? _self.localPersonalPhotoPath : localPersonalPhotoPath // ignore: cast_nullable_to_non_nullable
as String?,localNationalIdPath: freezed == localNationalIdPath ? _self.localNationalIdPath : localNationalIdPath // ignore: cast_nullable_to_non_nullable
as String?,localPassportPath: freezed == localPassportPath ? _self.localPassportPath : localPassportPath // ignore: cast_nullable_to_non_nullable
as String?,localCvPath: freezed == localCvPath ? _self.localCvPath : localCvPath // ignore: cast_nullable_to_non_nullable
as String?,localVideoPath: freezed == localVideoPath ? _self.localVideoPath : localVideoPath // ignore: cast_nullable_to_non_nullable
as String?,profileDetail: freezed == profileDetail ? _self.profileDetail : profileDetail // ignore: cast_nullable_to_non_nullable
as CandidateProfileDetailEntity?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfessionEntityCopyWith<$Res>? get selectedProfession {
    if (_self.selectedProfession == null) {
    return null;
  }

  return $ProfessionEntityCopyWith<$Res>(_self.selectedProfession!, (value) {
    return _then(_self.copyWith(selectedProfession: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExperienceLevelEntityCopyWith<$Res>? get selectedExperienceLevel {
    if (_self.selectedExperienceLevel == null) {
    return null;
  }

  return $ExperienceLevelEntityCopyWith<$Res>(_self.selectedExperienceLevel!, (value) {
    return _then(_self.copyWith(selectedExperienceLevel: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QualificationEntityCopyWith<$Res>? get selectedQualification {
    if (_self.selectedQualification == null) {
    return null;
  }

  return $QualificationEntityCopyWith<$Res>(_self.selectedQualification!, (value) {
    return _then(_self.copyWith(selectedQualification: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CountryEntityCopyWith<$Res>? get selectedCurrentCountry {
    if (_self.selectedCurrentCountry == null) {
    return null;
  }

  return $CountryEntityCopyWith<$Res>(_self.selectedCurrentCountry!, (value) {
    return _then(_self.copyWith(selectedCurrentCountry: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GenderEntityCopyWith<$Res>? get selectedGender {
    if (_self.selectedGender == null) {
    return null;
  }

  return $GenderEntityCopyWith<$Res>(_self.selectedGender!, (value) {
    return _then(_self.copyWith(selectedGender: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedPersonalPhoto {
    if (_self.uploadedPersonalPhoto == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedPersonalPhoto!, (value) {
    return _then(_self.copyWith(uploadedPersonalPhoto: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedNationalId {
    if (_self.uploadedNationalId == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedNationalId!, (value) {
    return _then(_self.copyWith(uploadedNationalId: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedPassport {
    if (_self.uploadedPassport == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedPassport!, (value) {
    return _then(_self.copyWith(uploadedPassport: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedCv {
    if (_self.uploadedCv == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedCv!, (value) {
    return _then(_self.copyWith(uploadedCv: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateDocumentEntityCopyWith<$Res>? get uploadedVideo {
    if (_self.uploadedVideo == null) {
    return null;
  }

  return $CandidateDocumentEntityCopyWith<$Res>(_self.uploadedVideo!, (value) {
    return _then(_self.copyWith(uploadedVideo: value));
  });
}/// Create a copy of JobSeekerProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CandidateProfileDetailEntityCopyWith<$Res>? get profileDetail {
    if (_self.profileDetail == null) {
    return null;
  }

  return $CandidateProfileDetailEntityCopyWith<$Res>(_self.profileDetail!, (value) {
    return _then(_self.copyWith(profileDetail: value));
  });
}
}

// dart format on
