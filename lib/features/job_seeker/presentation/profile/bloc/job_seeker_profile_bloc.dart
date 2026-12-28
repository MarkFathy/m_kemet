import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/core/services/session_manager.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/qualification_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/update_candidate_profile_params.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/lookups/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/update_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/upload_candidate_document_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/upload_candidate_video_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';

/// Shared singleton Bloc for job-seeker profile, lookups, and media uploads.
///
/// Kept as a plain `class` (not `final`) so widget/characterization tests can
/// use `MockBloc implements JobSeekerProfileBloc`.
class JobSeekerProfileBloc
    extends Bloc<JobSeekerProfileEvent, JobSeekerProfileState> {
  static const Duration refreshMinInterval = Duration(seconds: 30);

  final GetJobSeekerLookupsUseCase getJobSeekerLookupsUseCase;
  final GetCandidateProfileUseCase getCandidateProfileUseCase;
  final UpdateCandidateProfileUseCase updateCandidateProfileUseCase;
  final UploadCandidateDocumentUseCase uploadCandidateDocumentUseCase;
  final UploadCandidateVideoUseCase uploadCandidateVideoUseCase;
  final IInternetConnectionService internetConnectionService;
  final ValueListenable<int> notificationTrigger;
  final DateTime Function() _now;
  final Future<bool> Function() _isSessionActive;
  final Future<void> Function(bool) _setProfileCompleted;

  StreamSubscription<void>? _networkSubscription;
  VoidCallback? _notificationListener;
  RequestCancellation? _profileCancellation;
  DateTime? _lastProfileRefreshAt;

  /// Monotonic counter incremented on every [ProfileSessionReset] so in-flight
  /// requests from a previous account can never emit into the next session.
  int _sessionGeneration = 0;

  /// Per-slot generation counters & cancellation handles so a cancelled upload
  /// can never overwrite a re-upload or post-reset state.
  final Map<CandidateDocumentSlot, int> _uploadGenerations = {};
  final Map<CandidateDocumentSlot, RequestCancellation> _uploadCancellations =
      {};

  JobSeekerProfileBloc({
    required this.getJobSeekerLookupsUseCase,
    required this.getCandidateProfileUseCase,
    required this.updateCandidateProfileUseCase,
    required this.uploadCandidateDocumentUseCase,
    required this.uploadCandidateVideoUseCase,
    required this.internetConnectionService,
    required this.notificationTrigger,
    DateTime Function()? now,
    Future<bool> Function()? isJobSeekerSessionActive,
    Future<void> Function(bool)? setProfileCompleted,
  }) : _now = now ?? DateTime.now,
       _isSessionActive =
           isJobSeekerSessionActive ?? _defaultIsJobSeekerSessionActive,
       _setProfileCompleted =
           setProfileCompleted ?? SessionManager.setJobSeekerProfileCompleted,
       super(const JobSeekerProfileState()) {
    on<LoadInitialDataRequested>(_onLoadInitialData);
    on<RefreshProfileRequested>(_onRefreshProfile);
    on<ProfileLocaleChanged>(_onLocaleChanged);
    on<ProfileConnectivityRestored>(
      _onConnectivityRestored,
      transformer: droppable(),
    );
    on<ProfileNotificationTriggered>(_onNotificationTriggered);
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
    on<TargetCountryToggled>(_onTargetCountryToggled);
    on<LanguagesChanged>(
      (e, emit) => emit(state.copyWith(languages: e.languages)),
    );
    on<SkillsChanged>((e, emit) => emit(state.copyWith(skills: e.skills)));
    on<DocumentUploadRequested>(_onDocumentUpload, transformer: concurrent());
    on<PassportUploadingStarted>(
      (e, emit) =>
          emit(state.copyWith(passportStatus: DocumentUploadStatus.uploading)),
    );
    on<PassportStatusResetRequested>(_onPassportStatusReset);
    on<IntroVideoUploadRequested>(
      _onIntroVideoUpload,
      transformer: concurrent(),
    );
    on<ProfileSubmitRequested>(_onProfileSubmit, transformer: concurrent());
    on<ProfileSessionReset>(_onSessionReset, transformer: concurrent());
    on<ProfileFeedbackCleared>(
      (e, emit) => emit(state.copyWith(failure: null, feedback: null)),
    );

    _networkSubscription = internetConnectionService.connectivityRestoredStream
        .listen((_) {
          if (!isClosed) add(const JobSeekerProfileEvent.connectivityRestored());
        });
    _notificationListener = () {
      if (!isClosed) add(const JobSeekerProfileEvent.notificationTriggered());
    };
    notificationTrigger.addListener(_notificationListener!);
  }

  static Future<bool> _defaultIsJobSeekerSessionActive() async {
    final loggedIn = await SessionManager.isLoggedIn();
    if (!loggedIn) return false;
    final userType = await SessionManager.getUserType();
    return userType == null || userType.isEmpty || userType == 'job_seeker';
  }

  // ── Handlers ───────────────────────────────────────────────────────────────

  Future<void> _onLoadInitialData(
    LoadInitialDataRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) => _loadInitialData(emit: emit, completion: event.completion);

  Future<void> _onLocaleChanged(
    ProfileLocaleChanged event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    getJobSeekerLookupsUseCase.invalidateCache();
    await _loadInitialData(emit: emit, completion: event.completion);
  }

  Future<void> _loadInitialData({
    required Emitter<JobSeekerProfileState> emit,
    Completer<void>? completion,
  }) async {
    final sessionGen = _sessionGeneration;
    _profileCancellation?.cancel('superseded');
    final cancellation = _profileCancellation = RequestCancellation();
    try {
      if (isClosed || emit.isDone) return;
      emit(
        state.copyWith(
          lookupsStatus: LoadingStatus.loading,
          profileFetchStatus: LoadingStatus.loading,
          failure: null,
        ),
      );

      final (lookupsResult, profileResult) = await (
        getJobSeekerLookupsUseCase(),
        getCandidateProfileUseCase(
          GetCandidateProfileParams(cancellation: cancellation),
        ),
      ).wait;

      if (emit.isDone || sessionGen != _sessionGeneration) return;

      lookupsResult.fold(
        (failure) {
          if (failure is CancelledJobSeekerFailure) return;
          if (!emit.isDone) {
            emit(
              state.copyWith(
                lookupsStatus: LoadingStatus.failure,
                failure: failure,
                feedbackVersion: state.feedbackVersion + 1,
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
              ),
            );
          }
        },
      );

      if (emit.isDone ||
          sessionGen != _sessionGeneration ||
          cancellation != _profileCancellation) {
        return;
      }

      profileResult.fold(
        (failure) {
          if (failure is CancelledJobSeekerFailure) return;
          if (emit.isDone) return;
          if (failure is NotFoundJobSeekerFailure) {
            _lastProfileRefreshAt = _now();
            emit(
              state.copyWith(
                profileFetchStatus: LoadingStatus.success,
                profileDetail: null,
                hydrationVersion: state.hydrationVersion + 1,
              ),
            );
          } else {
            emit(
              state.copyWith(
                profileFetchStatus: LoadingStatus.failure,
                failure: failure,
                feedbackVersion: state.feedbackVersion + 1,
              ),
            );
          }
        },
        (profile) {
          _lastProfileRefreshAt = _now();
          _applyProfile(profile, emit, bumpHydration: true);
        },
      );
    } finally {
      _complete(completion);
    }
  }

  Future<void> _onRefreshProfile(
    RefreshProfileRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    try {
      if (isClosed || emit.isDone) return;
      if (state.isAnyDocumentUploading) return;
      if (!event.force && _lastProfileRefreshAt != null) {
        if (_now().difference(_lastProfileRefreshAt!) < refreshMinInterval) {
          return;
        }
      }
      await _fetchProfileBackground(emit);
    } finally {
      _complete(event.completion);
    }
  }

  Future<void> _onConnectivityRestored(
    ProfileConnectivityRestored event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    if (!_shouldAutoRetryInitialLoad(state)) return;
    final sessionGen = _sessionGeneration;
    if (!await _isSessionActive()) return;
    if (isClosed || emit.isDone || sessionGen != _sessionGeneration) return;
    if (!_shouldAutoRetryInitialLoad(state)) return;
    await _loadInitialData(emit: emit);
  }

  /// Auto-retries ONLY a failed initial/setup load, never submit, uploads,
  /// background refresh, or when a load is already in flight.
  static bool _shouldAutoRetryInitialLoad(JobSeekerProfileState s) {
    final hasInitialLoadFailure =
        s.lookupsStatus == LoadingStatus.failure ||
        s.profileFetchStatus == LoadingStatus.failure;
    final isLoading =
        s.lookupsStatus == LoadingStatus.loading ||
        s.profileFetchStatus == LoadingStatus.loading;
    return hasInitialLoadFailure && !isLoading && !s.isAnyDocumentUploading;
  }

  Future<void> _onNotificationTriggered(
    ProfileNotificationTriggered event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    if (isClosed || emit.isDone) return;
    if (state.isAnyDocumentUploading) return;
    final sessionGen = _sessionGeneration;
    if (!await _isSessionActive()) return;
    if (isClosed || emit.isDone || sessionGen != _sessionGeneration) return;
    if (state.isAnyDocumentUploading) return;
    await _fetchProfileBackground(emit);
  }

  Future<void> _fetchProfileBackground(
    Emitter<JobSeekerProfileState> emit,
  ) async {
    final sessionGen = _sessionGeneration;
    _profileCancellation?.cancel('superseded');
    final cancellation = _profileCancellation = RequestCancellation();
    final profileResult = await getCandidateProfileUseCase(
      GetCandidateProfileParams(cancellation: cancellation),
    );
    if (emit.isDone ||
        sessionGen != _sessionGeneration ||
        cancellation != _profileCancellation) {
      return;
    }
    profileResult.fold(
      (failure) {
        if (failure is CancelledJobSeekerFailure) return;
        // Keep current state on background refresh error.
      },
      (profile) {
        _lastProfileRefreshAt = _now();
        _applyProfile(profile, emit, bumpHydration: false);
      },
    );
  }

  void _applyProfile(
    CandidateProfileDetailEntity profile,
    Emitter<JobSeekerProfileState> emit, {
    required bool bumpHydration,
  }) {
    if (emit.isDone) return;

    final selectedProf = profile.professionId == null
        ? null
        : state.professions
              .where((p) => p.id == profile.professionId)
              .firstOrNull;

    final selectedExp = profile.experienceLevelId == null
        ? null
        : state.experienceLevels
              .where((e) => e.id == profile.experienceLevelId)
              .firstOrNull;

    QualificationEntity? selectedQual;
    if (profile.qualificationId != null) {
      selectedQual = state.qualifications
          .where((q) => q.id == profile.qualificationId)
          .firstOrNull;
    } else if (profile.qualification != null) {
      selectedQual = state.qualifications
          .where((q) => q.name == profile.qualification)
          .firstOrNull;
    }

    final selectedCountry = profile.currentCountryId == null
        ? null
        : state.countries
              .where((c) => c.id == profile.currentCountryId)
              .firstOrNull;

    final selectedTargets = <CountryEntity>[];
    for (final targetId in profile.targetCountryIds) {
      final matched = state.countries.where((c) => c.id == targetId);
      if (matched.isNotEmpty) selectedTargets.add(matched.first);
    }

    final personalPhoto = profile.documents
        .where((d) => d.documentType == CandidateDocumentSlot.personalPhoto.apiType)
        .firstOrNull;
    final nationalId = profile.documents
        .where((d) => d.documentType == CandidateDocumentSlot.nationalId.apiType)
        .firstOrNull;
    final passport = profile.documents
        .where((d) => d.documentType == CandidateDocumentSlot.passport.apiType)
        .firstOrNull;
    final cv = profile.documents
        .where((d) => d.documentType == CandidateDocumentSlot.cv.apiType)
        .firstOrNull;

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
        selectedTargetCountries: selectedTargets,
        languages: profile.languages,
        skills: profile.skills,
        uploadedPersonalPhoto: personalPhoto,
        uploadedNationalId: nationalId,
        uploadedPassport: passport,
        uploadedCv: cv,
        hydrationVersion: bumpHydration
            ? state.hydrationVersion + 1
            : state.hydrationVersion,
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

  int _beginUploadSlot(CandidateDocumentSlot slot, RequestCancellation token) {
    _uploadCancellations[slot]?.cancel('superseded');
    _uploadCancellations[slot] = token;
    final nextGen = (_uploadGenerations[slot] ?? 0) + 1;
    _uploadGenerations[slot] = nextGen;
    return nextGen;
  }

  bool _isCurrentUpload(
    CandidateDocumentSlot slot,
    int slotGen,
    int sessionGen,
  ) => sessionGen == _sessionGeneration && _uploadGenerations[slot] == slotGen;

  Future<void> _onDocumentUpload(
    DocumentUploadRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    final slot = event.slot;
    final sessionGen = _sessionGeneration;
    final cancellation = RequestCancellation();
    final slotGen = _beginUploadSlot(slot, cancellation);

    try {
      if (isClosed || emit.isDone) return;
      emit(_applySlotState(state, slot, DocumentUploadStatus.uploading));

      final result = await uploadCandidateDocumentUseCase(
        UploadCandidateDocumentParams(
          documentType: slot.apiType,
          filePath: event.filePath,
          cancellation: cancellation,
        ),
      );

      if (emit.isDone || !_isCurrentUpload(slot, slotGen, sessionGen)) return;

      result.fold(
        (failure) {
          if (failure is CancelledJobSeekerFailure) return;
          emit(
            _applySlotState(
              state,
              slot,
              DocumentUploadStatus.failure,
              failure: failure,
              bumpFeedback: true,
            ),
          );
        },
        (doc) => emit(
          _applySlotState(
            state,
            slot,
            DocumentUploadStatus.success,
            localPath: event.filePath,
            doc: doc,
            feedback: _feedbackForSlot(slot),
            bumpFeedback: true,
          ),
        ),
      );
    } finally {
      if (_isCurrentUpload(slot, slotGen, sessionGen)) {
        _uploadCancellations.remove(slot);
      }
      _complete(event.completion);
    }
  }

  ProfileFeedback _feedbackForSlot(CandidateDocumentSlot slot) =>
      switch (slot) {
        CandidateDocumentSlot.personalPhoto =>
          ProfileFeedback.personalPhotoUploaded,
        CandidateDocumentSlot.nationalId => ProfileFeedback.nationalIdUploaded,
        CandidateDocumentSlot.passport => ProfileFeedback.passportUploaded,
        CandidateDocumentSlot.cv => ProfileFeedback.cvUploaded,
        CandidateDocumentSlot.video => ProfileFeedback.videoUploaded,
      };

  JobSeekerProfileState _applySlotState(
    JobSeekerProfileState s,
    CandidateDocumentSlot slot,
    DocumentUploadStatus status, {
    String? localPath,
    CandidateDocumentEntity? doc,
    JobSeekerFailure? failure,
    ProfileFeedback? feedback,
    bool bumpFeedback = false,
  }) {
    final nextVersion = bumpFeedback
        ? s.feedbackVersion + 1
        : s.feedbackVersion;
    return switch (slot) {
      CandidateDocumentSlot.personalPhoto => s.copyWith(
        personalPhotoStatus: status,
        localPersonalPhotoPath: localPath ?? s.localPersonalPhotoPath,
        uploadedPersonalPhoto: doc ?? s.uploadedPersonalPhoto,
        failure: failure,
        feedback: feedback,
        feedbackVersion: nextVersion,
      ),
      CandidateDocumentSlot.nationalId => s.copyWith(
        nationalIdStatus: status,
        localNationalIdPath: localPath ?? s.localNationalIdPath,
        uploadedNationalId: doc ?? s.uploadedNationalId,
        failure: failure,
        feedback: feedback,
        feedbackVersion: nextVersion,
      ),
      CandidateDocumentSlot.passport => s.copyWith(
        passportStatus: status,
        localPassportPath: localPath ?? s.localPassportPath,
        uploadedPassport: doc ?? s.uploadedPassport,
        failure: failure,
        feedback: feedback,
        feedbackVersion: nextVersion,
      ),
      CandidateDocumentSlot.cv => s.copyWith(
        cvStatus: status,
        localCvPath: localPath ?? s.localCvPath,
        uploadedCv: doc ?? s.uploadedCv,
        failure: failure,
        feedback: feedback,
        feedbackVersion: nextVersion,
      ),
      CandidateDocumentSlot.video => s.copyWith(
        videoStatus: status,
        localVideoPath: localPath ?? s.localVideoPath,
        uploadedVideo: doc ?? s.uploadedVideo,
        failure: failure,
        feedback: feedback,
        feedbackVersion: nextVersion,
      ),
    };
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

  Future<void> _onIntroVideoUpload(
    IntroVideoUploadRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    const slot = CandidateDocumentSlot.video;
    final sessionGen = _sessionGeneration;
    final cancellation = RequestCancellation();
    final slotGen = _beginUploadSlot(slot, cancellation);

    try {
      if (isClosed || emit.isDone) return;
      emit(
        state.copyWith(
          videoStatus: DocumentUploadStatus.uploading,
          videoUploadProgress: 0.0,
          failure: null,
          feedback: null,
        ),
      );

      final result = await uploadCandidateVideoUseCase(
        UploadCandidateVideoParams(
          filePath: event.filePath,
          durationSeconds: event.durationSeconds,
          cancellation: cancellation,
          onProgress: (progress) {
            if (!emit.isDone && _isCurrentUpload(slot, slotGen, sessionGen)) {
              emit(state.copyWith(videoUploadProgress: progress));
            }
          },
        ),
      );

      if (emit.isDone || !_isCurrentUpload(slot, slotGen, sessionGen)) return;

      result.fold(
        (failure) {
          if (failure is CancelledJobSeekerFailure) return;
          emit(
            state.copyWith(
              videoStatus: DocumentUploadStatus.failure,
              videoUploadProgress: 0.0,
              failure: failure,
              feedback: null,
              feedbackVersion: state.feedbackVersion + 1,
            ),
          );
        },
        (doc) {
          emit(
            state.copyWith(
              videoStatus: DocumentUploadStatus.success,
              videoUploadProgress: 1.0,
              localVideoPath: event.filePath,
              uploadedVideo: doc,
              failure: null,
              feedback: ProfileFeedback.videoUploaded,
              feedbackVersion: state.feedbackVersion + 1,
            ),
          );
        },
      );
    } finally {
      if (_isCurrentUpload(slot, slotGen, sessionGen)) {
        _uploadCancellations.remove(slot);
      }
      _complete(event.completion);
    }
  }

  Future<void> _onProfileSubmit(
    ProfileSubmitRequested event,
    Emitter<JobSeekerProfileState> emit,
  ) async {
    final sessionGen = _sessionGeneration;
    try {
      if (isClosed || emit.isDone) return;
      if (state.isAnyDocumentUploading) {
        emit(
          state.copyWith(
            failure: null,
            feedback: ProfileFeedback.waitMediaUpload,
            feedbackVersion: state.feedbackVersion + 1,
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          submitStatus: SubmissionStatus.loading,
          failure: null,
          feedback: null,
        ),
      );

      final request = UpdateCandidateProfileParams(
        name: event.name,
        birthDate: event.birthDate,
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
      if (emit.isDone || sessionGen != _sessionGeneration) return;

      await result.fold(
        (failure) async {
          if (emit.isDone || sessionGen != _sessionGeneration) return;
          emit(
            state.copyWith(
              submitStatus: SubmissionStatus.failure,
              failure: failure,
              feedbackVersion: state.feedbackVersion + 1,
            ),
          );
        },
        (profile) async {
          await _setProfileCompleted(true);
          if (emit.isDone || sessionGen != _sessionGeneration) return;
          emit(
            state.copyWith(
              submitStatus: SubmissionStatus.success,
              profileDetail: profile,
              feedback: ProfileFeedback.profileSubmitted,
              feedbackVersion: state.feedbackVersion + 1,
            ),
          );
        },
      );
    } finally {
      _complete(event.completion);
    }
  }

  void _onSessionReset(
    ProfileSessionReset event,
    Emitter<JobSeekerProfileState> emit,
  ) {
    _sessionGeneration++;
    _profileCancellation?.cancel('session reset');
    _profileCancellation = null;
    for (final slot in CandidateDocumentSlot.values) {
      _uploadGenerations[slot] = (_uploadGenerations[slot] ?? 0) + 1;
      _uploadCancellations.remove(slot)?.cancel('session reset');
    }
    _lastProfileRefreshAt = null;
    emit(const JobSeekerProfileState());
  }

  void _complete(Completer<void>? completer) {
    if (completer != null && !completer.isCompleted) {
      completer.complete();
    }
  }

  @override
  Future<void> close() {
    unawaited(_networkSubscription?.cancel());
    if (_notificationListener != null) {
      notificationTrigger.removeListener(_notificationListener!);
    }
    _profileCancellation?.cancel('bloc closed');
    for (final cancellation in _uploadCancellations.values) {
      cancellation.cancel('bloc closed');
    }
    _uploadCancellations.clear();
    return super.close();
  }
}
