import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/auth/domain/entities/gender_entity.dart';
import 'package:m_kemet/src/features/job_seeker/data/models/candidate_profile_update_request.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_profile_detail_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/experience_level_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/qualification_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/update_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/upload_candidate_document_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/upload_candidate_video_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';

class JobSeekerProfileBloc
    extends Bloc<JobSeekerProfileEvent, JobSeekerProfileState> {
  final GetJobSeekerLookupsUseCase getJobSeekerLookupsUseCase;
  final GetCandidateProfileUseCase getCandidateProfileUseCase;
  final UpdateCandidateProfileUseCase updateCandidateProfileUseCase;
  final UploadCandidateDocumentUseCase uploadCandidateDocumentUseCase;
  final UploadCandidateVideoUseCase uploadCandidateVideoUseCase;

  CancelToken? _profileCancelToken;

  JobSeekerProfileBloc({
    required this.getJobSeekerLookupsUseCase,
    required this.getCandidateProfileUseCase,
    required this.updateCandidateProfileUseCase,
    required this.uploadCandidateDocumentUseCase,
    required this.uploadCandidateVideoUseCase,
  }) : super(const JobSeekerProfileState()) {
    on<LoadInitialDataRequested>(_onLoadInitialData);
    on<RefreshProfileRequested>(_onRefreshProfile);
    on<IdentityDocumentChoiceSelected>(
      (e, emit) => emit(state.copyWith(identityDocumentChoice: e.choice)),
    );
    on<ProfessionSelected>(
      (e, emit) => emit(state.copyWith(selectedProfession: e.profession)),
    );
    on<ExperienceLevelSelected>(
      (e, emit) => emit(state.copyWith(selectedExperienceLevel: e.expLevel)),
    );
    on<QualificationSelected>(
      (e, emit) => emit(state.copyWith(selectedQualification: e.qualification)),
    );
    on<CurrentCountrySelected>(
      (e, emit) => emit(state.copyWith(selectedCurrentCountry: e.country)),
    );
    on<GenderSelected>(
      (e, emit) => emit(state.copyWith(selectedGender: e.gender)),
    );
    on<TargetCountryToggled>(_onTargetCountryToggled);
    on<LanguagesChanged>(
      (e, emit) => emit(state.copyWith(languages: e.languages)),
    );
    on<SkillsChanged>((e, emit) => emit(state.copyWith(skills: e.skills)));
    on<PersonalPhotoUploadRequested>(_onPersonalPhotoUpload);
    on<NationalIdUploadRequested>(_onNationalIdUpload);
    on<PassportUploadingStarted>(
      (e, emit) =>
          emit(state.copyWith(passportStatus: DocumentUploadStatus.uploading)),
    );
    on<PassportStatusResetRequested>(_onPassportStatusReset);
    on<PassportUploadRequested>(_onPassportUpload);
    on<CvUploadRequested>(_onCvUpload);
    on<IntroVideoUploadRequested>(_onIntroVideoUpload);
    on<ProfileSubmitRequested>(_onProfileSubmit);
  }

  // ── Stable public facades (existing call sites) ────────────────────────────

  Future<void> loadInitialData() => _awaitCompletion(
    (completer) => LoadInitialDataRequested(completion: completer),
  );

  Future<void> refreshProfile() => _awaitCompletion(
    (completer) => RefreshProfileRequested(completion: completer),
  );

  void selectIdentityDocumentChoice(IdentityDocumentChoice choice) =>
      add(IdentityDocumentChoiceSelected(choice));

  void selectProfession(ProfessionEntity? profession) =>
      add(ProfessionSelected(profession));

  void selectExperienceLevel(ExperienceLevelEntity? expLevel) =>
      add(ExperienceLevelSelected(expLevel));

  void selectQualification(QualificationEntity? qualification) =>
      add(QualificationSelected(qualification));

  void selectCurrentCountry(CountryEntity? country) =>
      add(CurrentCountrySelected(country));

  void selectGender(GenderEntity? gender) => add(GenderSelected(gender));

  void toggleTargetCountry(CountryEntity country) =>
      add(TargetCountryToggled(country));

  void setLanguages(List<String> languages) => add(LanguagesChanged(languages));

  void setSkills(List<String> skills) => add(SkillsChanged(skills));

  Future<void> uploadPersonalPhoto(File file) => _awaitCompletion(
    (completer) => PersonalPhotoUploadRequested(file, completion: completer),
  );

  Future<void> uploadNationalId(File file) => _awaitCompletion(
    (completer) => NationalIdUploadRequested(file, completion: completer),
  );

  void setPassportUploading() => add(const PassportUploadingStarted());

  void resetPassportStatus() => add(const PassportStatusResetRequested());

  Future<void> uploadPassport(File file) => _awaitCompletion(
    (completer) => PassportUploadRequested(file, completion: completer),
  );

  Future<void> uploadCv(File file) => _awaitCompletion(
    (completer) => CvUploadRequested(file, completion: completer),
  );

  Future<void> uploadIntroVideo(File file, {int? durationSeconds}) =>
      _awaitCompletion(
        (completer) => IntroVideoUploadRequested(
          file,
          durationSeconds: durationSeconds,
          completion: completer,
        ),
      );

  Future<void> submitProfile({
    String? name,
    String? birthDate,
    int? qualificationId,
    String? qualification,
    String? subSpecialization,
    int? experienceYears,
    num? expectedSalary,
    String? summary,
  }) => _awaitCompletion(
    (completer) => ProfileSubmitRequested(
      name: name,
      birthDate: birthDate,
      qualificationId: qualificationId,
      qualification: qualification,
      subSpecialization: subSpecialization,
      experienceYears: experienceYears,
      expectedSalary: expectedSalary,
      summary: summary,
      completion: completer,
    ),
  );

  Future<void> _awaitCompletion(
    JobSeekerProfileEvent Function(Completer<void> completer) buildEvent,
  ) async {
    if (isClosed) return;
    final completer = Completer<void>();
    add(buildEvent(completer));
    await completer.future;
  }

  // ── Handlers ───────────────────────────────────────────────────────────────

  Future<void> _onLoadInitialData(
    LoadInitialDataRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    _profileCancelToken?.cancel('superseded');
    final cancelToken = _profileCancelToken = CancelToken();
    try {
      if (isClosed || emit.isDone) return;
      emit(
        state.copyWith(
          lookupsStatus: LoadingStatus.loading,
          profileFetchStatus: LoadingStatus.loading,
        ),
      );

      final lookupsResult = await getJobSeekerLookupsUseCase();
      if (emit.isDone) return;
      lookupsResult.fold(
        (failure) {
          if (!emit.isDone) {
            emit(
              state.copyWith(
                lookupsStatus: LoadingStatus.failure,
                errorMessage: failure.serverException.message,
              ),
            );
          }
        },
        (lookups) {
          if (!emit.isDone) {
            emit(
              state.copyWith(
                lookupsStatus: LoadingStatus.success,
                professions: lookups.professions,
                experienceLevels: lookups.experienceLevels,
                qualifications: lookups.qualifications,
                countries: lookups.countries,
                genders: lookups.genders,
              ),
            );
          }
        },
      );

      final profileResult = await getCandidateProfileUseCase(
        cancelToken: cancelToken,
      );
      if (emit.isDone || cancelToken != _profileCancelToken) return;
      profileResult.fold((failure) {
        if (failure.serverException is CancelledException) return;
        if (!emit.isDone) {
          emit(
            state.copyWith(
              profileFetchStatus: LoadingStatus.success,
              profileDetail: null,
            ),
          );
        }
      }, (profile) => _applyProfile(profile, emit));
    } finally {
      _complete(event.completion);
    }
  }

  Future<void> _onRefreshProfile(
    RefreshProfileRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    _profileCancelToken?.cancel('superseded');
    final cancelToken = _profileCancelToken = CancelToken();
    try {
      if (isClosed) return;
      final profileResult = await getCandidateProfileUseCase(
        cancelToken: cancelToken,
      );
      if (emit.isDone || cancelToken != _profileCancelToken) return;
      profileResult.fold((failure) {
        if (failure.serverException is CancelledException) return;
        // Keep current state on error.
      }, (profile) => _applyProfile(profile, emit));
    } finally {
      _complete(event.completion);
    }
  }

  void _applyProfile(
    CandidateProfileDetailEntity profile,
    Emitter<JobSeekerProfileState> emit,
  ) {
    if (emit.isDone) return;

    ProfessionEntity? selectedProf;
    if (profile.professionId != null) {
      final matched = state.professions.where(
        (p) => p.id == profile.professionId,
      );
      if (matched.isNotEmpty) selectedProf = matched.first;
    }

    ExperienceLevelEntity? selectedExp;
    if (profile.experienceLevelId != null) {
      final matched = state.experienceLevels.where(
        (e) => e.id == profile.experienceLevelId,
      );
      if (matched.isNotEmpty) selectedExp = matched.first;
    }

    QualificationEntity? selectedQual;
    if (profile.qualificationId != null) {
      final matched = state.qualifications.where(
        (q) => q.id == profile.qualificationId,
      );
      if (matched.isNotEmpty) selectedQual = matched.first;
    } else if (profile.qualification != null) {
      final matched = state.qualifications.where(
        (q) => q.name == profile.qualification,
      );
      if (matched.isNotEmpty) selectedQual = matched.first;
    }

    CountryEntity? selectedCountry;
    if (profile.currentCountryId != null) {
      final matched = state.countries.where(
        (c) => c.id == profile.currentCountryId,
      );
      if (matched.isNotEmpty) selectedCountry = matched.first;
    }

    GenderEntity? selectedGen;
    if (profile.genderId != null) {
      final matched = state.genders.where((g) => g.id == profile.genderId);
      if (matched.isNotEmpty) selectedGen = matched.first;
    }

    final selectedTargets = <CountryEntity>[];
    for (final targetId in profile.targetCountryIds) {
      final matched = state.countries.where((c) => c.id == targetId);
      if (matched.isNotEmpty) selectedTargets.add(matched.first);
    }

    final personalPhoto = profile.documents
        .where((d) => d.documentType == 'personal_photo')
        .firstOrNull;
    final nationalId = profile.documents
        .where((d) => d.documentType == 'national_id')
        .firstOrNull;
    final passport = profile.documents
        .where((d) => d.documentType == 'passport')
        .firstOrNull;
    final cv = profile.documents
        .where((d) => d.documentType == 'cv')
        .firstOrNull;

    // Auto-detect choice if the user already uploaded documents in a prior session.
    var detectedChoice = state.identityDocumentChoice;
    if (nationalId != null && passport != null) {
      detectedChoice = IdentityDocumentChoice.both;
    } else if (passport != null) {
      detectedChoice = IdentityDocumentChoice.passport;
    } else if (nationalId != null) {
      detectedChoice = IdentityDocumentChoice.nationalId;
    }

    emit(
      state.copyWith(
        profileFetchStatus: LoadingStatus.success,
        profileDetail: profile,
        identityDocumentChoice: detectedChoice,
        selectedProfession: selectedProf,
        selectedExperienceLevel: selectedExp,
        selectedQualification: selectedQual,
        selectedCurrentCountry: selectedCountry,
        selectedGender: selectedGen,
        selectedTargetCountries: selectedTargets,
        languages: profile.languages,
        skills: profile.skills,
        uploadedPersonalPhoto: personalPhoto,
        uploadedNationalId: nationalId,
        uploadedPassport: passport,
        uploadedCv: cv,
      ),
    );
  }

  void _onTargetCountryToggled(
    TargetCountryToggled event,
    Emitter<JobSeekerProfileState> emit,
  ) {
    final updated = List<CountryEntity>.from(state.selectedTargetCountries);
    if (updated.any((c) => c.id == event.country.id)) {
      updated.removeWhere((c) => c.id == event.country.id);
    } else {
      updated.add(event.country);
    }
    emit(state.copyWith(selectedTargetCountries: updated));
  }

  Future<void> _onPersonalPhotoUpload(
    PersonalPhotoUploadRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    try {
      if (isClosed) return;
      emit(
        state.copyWith(
          personalPhotoStatus: DocumentUploadStatus.uploading,
          localPersonalPhotoPath: event.file.path,
          errorMessage: null,
          successMessage: null,
        ),
      );

      final result = await uploadCandidateDocumentUseCase(
        documentType: 'personal_photo',
        file: event.file,
      );
      if (emit.isDone) return;

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              personalPhotoStatus: DocumentUploadStatus.failure,
              uploadedPersonalPhoto: null,
              errorMessage: failure.serverException.message,
              successMessage: null,
            ),
          );
        },
        (doc) {
          emit(
            state.copyWith(
              personalPhotoStatus: DocumentUploadStatus.success,
              uploadedPersonalPhoto: doc,
              errorMessage: null,
              successMessage: S.current.uploadPersonalPhotoSuccess,
            ),
          );
        },
      );
    } finally {
      _complete(event.completion);
    }
  }

  Future<void> _onNationalIdUpload(
    NationalIdUploadRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    try {
      if (isClosed) return;
      emit(
        state.copyWith(
          nationalIdStatus: DocumentUploadStatus.uploading,
          localNationalIdPath: event.file.path,
          errorMessage: null,
          successMessage: null,
        ),
      );

      final result = await uploadCandidateDocumentUseCase(
        documentType: 'national_id',
        file: event.file,
      );
      if (emit.isDone) return;

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              nationalIdStatus: DocumentUploadStatus.failure,
              uploadedNationalId: null,
              errorMessage: failure.serverException.message,
              successMessage: null,
            ),
          );
        },
        (doc) {
          emit(
            state.copyWith(
              nationalIdStatus: DocumentUploadStatus.success,
              uploadedNationalId: doc,
              errorMessage: null,
              successMessage: S.current.uploadNationalIdSuccess,
            ),
          );
        },
      );
    } finally {
      _complete(event.completion);
    }
  }

  void _onPassportStatusReset(
    PassportStatusResetRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) {
    emit(
      state.copyWith(
        passportStatus: state.uploadedPassport != null
            ? DocumentUploadStatus.success
            : DocumentUploadStatus.initial,
      ),
    );
  }

  Future<void> _onPassportUpload(
    PassportUploadRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    try {
      if (isClosed) return;
      emit(
        state.copyWith(
          passportStatus: DocumentUploadStatus.uploading,
          localPassportPath: event.file.path,
          errorMessage: null,
          successMessage: null,
        ),
      );

      final result = await uploadCandidateDocumentUseCase(
        documentType: 'passport',
        file: event.file,
      );
      if (emit.isDone) return;

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              passportStatus: DocumentUploadStatus.failure,
              uploadedPassport: null,
              errorMessage: failure.serverException.message,
              successMessage: null,
            ),
          );
        },
        (doc) {
          emit(
            state.copyWith(
              passportStatus: DocumentUploadStatus.success,
              uploadedPassport: doc,
              errorMessage: null,
              successMessage: S.current.uploadPassportSuccess,
            ),
          );
        },
      );
    } finally {
      _complete(event.completion);
    }
  }

  Future<void> _onCvUpload(
    CvUploadRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    try {
      if (isClosed) return;
      emit(
        state.copyWith(
          cvStatus: DocumentUploadStatus.uploading,
          localCvPath: event.file.path,
          errorMessage: null,
          successMessage: null,
        ),
      );

      final result = await uploadCandidateDocumentUseCase(
        documentType: 'cv',
        file: event.file,
      );
      if (emit.isDone) return;

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              cvStatus: DocumentUploadStatus.failure,
              uploadedCv: null,
              errorMessage: failure.serverException.message,
              successMessage: null,
            ),
          );
        },
        (doc) {
          emit(
            state.copyWith(
              cvStatus: DocumentUploadStatus.success,
              uploadedCv: doc,
              errorMessage: null,
              successMessage: S.current.uploadCvSuccess,
            ),
          );
        },
      );
    } finally {
      _complete(event.completion);
    }
  }

  Future<void> _onIntroVideoUpload(
    IntroVideoUploadRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    try {
      if (isClosed) return;
      emit(
        state.copyWith(
          videoStatus: DocumentUploadStatus.uploading,
          videoUploadProgress: 0.0,
          localVideoPath: event.file.path,
          errorMessage: null,
          successMessage: null,
        ),
      );

      final result = await uploadCandidateVideoUseCase(
        videoFile: event.file,
        durationSeconds: event.durationSeconds,
        onSendProgress: (sent, total) {
          if (!emit.isDone && total > 0) {
            emit(state.copyWith(videoUploadProgress: sent / total));
          }
        },
      );
      if (emit.isDone) return;

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              videoStatus: DocumentUploadStatus.failure,
              videoUploadProgress: 0.0,
              uploadedVideo: null,
              errorMessage: failure.serverException.message,
              successMessage: null,
            ),
          );
        },
        (doc) {
          emit(
            state.copyWith(
              videoStatus: DocumentUploadStatus.success,
              videoUploadProgress: 1.0,
              uploadedVideo: doc,
              errorMessage: null,
              successMessage: S.current.uploadVideoSuccess,
            ),
          );
        },
      );
    } finally {
      _complete(event.completion);
    }
  }

  Future<void> _onProfileSubmit(
    ProfileSubmitRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    try {
      if (isClosed) return;
      if (state.isAnyDocumentUploading) {
        emit(state.copyWith(errorMessage: S.current.waitMediaUploadMsg));
        return;
      }

      emit(
        state.copyWith(
          submitStatus: SubmissionStatus.loading,
          errorMessage: null,
          successMessage: null,
        ),
      );

      final request = CandidateProfileUpdateRequest(
        name: event.name,
        birthDate: event.birthDate,
        genderId: state.selectedGender?.id,
        currentCountryId: state.selectedCurrentCountry?.id,
        qualificationId:
            event.qualificationId ?? state.selectedQualification?.id,
        qualification: event.qualification ?? state.selectedQualification?.name,
        subSpecialization: event.subSpecialization,
        experienceYears: event.experienceYears,
        experienceLevelId: state.selectedExperienceLevel?.id,
        expectedSalary: event.expectedSalary,
        languages: state.languages.isNotEmpty ? state.languages : null,
        skills: state.skills.isNotEmpty ? state.skills : null,
        summary: event.summary,
        professionId: state.selectedProfession?.id,
        targetCountryIds: state.selectedTargetCountries
            .map((c) => c.id)
            .toList(),
      );

      final result = await updateCandidateProfileUseCase(request);
      if (emit.isDone) return;

      await result.fold(
        (failure) async {
          if (emit.isDone) return;
          emit(
            state.copyWith(
              submitStatus: SubmissionStatus.failure,
              errorMessage: failure.serverException.message,
            ),
          );
        },
        (profile) async {
          await SessionManager.setJobSeekerProfileCompleted(true);
          if (emit.isDone) return;
          emit(
            state.copyWith(
              submitStatus: SubmissionStatus.success,
              profileDetail: profile,
              successMessage: S.current.submitProfileSuccessMsg,
            ),
          );
        },
      );
    } finally {
      _complete(event.completion);
    }
  }

  void _complete(Completer<void>? completer) {
    if (completer != null && !completer.isCompleted) {
      completer.complete();
    }
  }

  @override
  Future<void> close() {
    _profileCancelToken?.cancel('bloc closed');
    return super.close();
  }
}
