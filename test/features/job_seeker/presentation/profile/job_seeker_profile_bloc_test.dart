import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/di/job_seeker_di.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/job_seeker_lookups_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_document_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/update_candidate_profile_params.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/lookups/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/update_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/upload_candidate_document_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/upload_candidate_video_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockJobSeekerRepository extends Mock implements JobSeekerRepository {}

class _MockInternetConnectionService extends Mock
    implements IInternetConnectionService {}

void main() {
  setUpAll(() {
    registerFallbackValue(const UpdateCandidateProfileParams());
    registerFallbackValue(RequestCancellation());
  });

  late _MockJobSeekerRepository repo;
  late _MockInternetConnectionService internetService;
  late StreamController<void> connectivityController;
  late ValueNotifier<int> notificationNotifier;
  late DateTime fakeNow;
  late bool sessionActive;

  const emptyLookups = JobSeekerLookupsEntity(
    professions: [],
    experienceLevels: [],
    qualifications: [],
    countries: [],
  );

  const sampleProfile = CandidateProfileDetailEntity(
    id: 1,
    name: 'Candidate A',
  );

  setUp(() {
    repo = _MockJobSeekerRepository();
    internetService = _MockInternetConnectionService();
    connectivityController = StreamController<void>.broadcast();
    notificationNotifier = ValueNotifier<int>(0);
    fakeNow = DateTime(2026, 12, 28, 12);
    sessionActive = true;

    when(() => internetService.connectivityRestoredStream)
        .thenAnswer((_) => connectivityController.stream);
    when(repo.invalidateLookupsCache).thenReturn(null);
    when(repo.getLookups).thenAnswer((_) async => const Right(emptyLookups));
    when(
      () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
    ).thenAnswer((_) async => const Right(sampleProfile));
  });

  tearDown(() async {
    await connectivityController.close();
    notificationNotifier.dispose();
  });

  JobSeekerProfileBloc buildBloc() => JobSeekerProfileBloc(
    getJobSeekerLookupsUseCase: GetJobSeekerLookupsUseCase(repo),
    getCandidateProfileUseCase: GetCandidateProfileUseCase(repo),
    updateCandidateProfileUseCase: UpdateCandidateProfileUseCase(repo),
    uploadCandidateDocumentUseCase: UploadCandidateDocumentUseCase(repo),
    uploadCandidateVideoUseCase: UploadCandidateVideoUseCase(repo),
    internetConnectionService: internetService,
    notificationTrigger: notificationNotifier,
    now: () => fakeNow,
    isJobSeekerSessionActive: () async => sessionActive,
    setProfileCompleted: (_) async {},
  );

  Future<void> dispatchAndWait(
    JobSeekerProfileBloc bloc,
    JobSeekerProfileEvent Function(Completer<void>) build,
  ) async {
    final c = Completer<void>();
    bloc.add(build(c));
    await c.future;
  }

  test(
    'initialLoadRequested emits profileFetchStatus.failure with typed failure on 500',
    () async {
      when(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      ).thenAnswer(
        (_) async => const Left(
          JobSeekerFailure.server(
            statusCode: 500,
            backendMessage: 'Server error',
          ),
        ),
      );

      final bloc = buildBloc();
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.initialLoadRequested(completion: c),
      );

      expect(bloc.state.profileFetchStatus, LoadingStatus.failure);
      expect(
        bloc.state.failure,
        const JobSeekerFailure.server(
          statusCode: 500,
          backendMessage: 'Server error',
        ),
      );
      expect(bloc.state.hydrationVersion, 0);
      await bloc.close();
    },
  );

  test(
    'initialLoadRequested emits success with null profileDetail on notFound and bumps hydrationVersion',
    () async {
      when(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      ).thenAnswer((_) async => const Left(JobSeekerFailure.notFound()));

      final bloc = buildBloc();
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.initialLoadRequested(completion: c),
      );

      expect(bloc.state.profileFetchStatus, LoadingStatus.success);
      expect(bloc.state.profileDetail, isNull);
      expect(bloc.state.hydrationVersion, 1);
      await bloc.close();
    },
  );

  test(
    'failed re-upload preserves previously uploaded document and clears uploading flag',
    () async {
      const existingDoc = CandidateDocumentEntity(
        id: 1,
        documentType: 'personal_photo',
        fileUrl: 'https://cdn.example.invalid/photo.jpg',
      );
      when(
        () => repo.uploadDocument(
          documentType: any(named: 'documentType'),
          filePath: any(named: 'filePath'),
          onProgress: any(named: 'onProgress'),
          cancellation: any(named: 'cancellation'),
        ),
      ).thenAnswer((_) async => const Right(existingDoc));

      final bloc = buildBloc();
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.documentUploadRequested(
          slot: CandidateDocumentSlot.personalPhoto,
          filePath: 'old.jpg',
          completion: c,
        ),
      );
      expect(bloc.state.uploadedPersonalPhoto, existingDoc);
      expect(bloc.state.feedback, ProfileFeedback.personalPhotoUploaded);

      when(
        () => repo.uploadDocument(
          documentType: any(named: 'documentType'),
          filePath: any(named: 'filePath'),
          onProgress: any(named: 'onProgress'),
          cancellation: any(named: 'cancellation'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          JobSeekerFailure.server(
            statusCode: 500,
            backendMessage: 'Upload failed',
          ),
        ),
      );

      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.documentUploadRequested(
          slot: CandidateDocumentSlot.personalPhoto,
          filePath: 'new.jpg',
          completion: c,
        ),
      );

      expect(bloc.state.uploadedPersonalPhoto, existingDoc);
      expect(bloc.state.personalPhotoStatus, DocumentUploadStatus.failure);
      expect(bloc.state.isAnyDocumentUploading, isFalse);
      expect(
        bloc.state.failure,
        const JobSeekerFailure.server(
          statusCode: 500,
          backendMessage: 'Upload failed',
        ),
      );
      await bloc.close();
    },
  );

  test(
    'submitRequested while uploading emits waitMediaUpload and does not call API',
    () async {
      final uploadCompleter = Completer<Either<JobSeekerFailure, CandidateDocumentEntity>>();
      when(
        () => repo.uploadDocument(
          documentType: any(named: 'documentType'),
          filePath: any(named: 'filePath'),
          onProgress: any(named: 'onProgress'),
          cancellation: any(named: 'cancellation'),
        ),
      ).thenAnswer((_) => uploadCompleter.future);

      final bloc = buildBloc()
        ..add(const JobSeekerProfileEvent.passportUploadingStarted());
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.isAnyDocumentUploading, isTrue);

      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.submitRequested(completion: c),
      );

      expect(bloc.state.feedback, ProfileFeedback.waitMediaUpload);
      verifyNever(() => repo.updateCandidateProfile(any()));
      await bloc.close();
    },
  );

  test(
    'refresh/connectivity/notification while uploading are ignored and Completer completes',
    () async {
      final bloc = buildBloc()
        ..add(const JobSeekerProfileEvent.passportUploadingStarted());
      await Future<void>.delayed(Duration.zero);

      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.refreshRequested(
          completion: c,
          force: true,
        ),
      );
      connectivityController.add(null);
      notificationNotifier.value++;
      await Future<void>.delayed(Duration.zero);

      verifyNever(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      );
      await bloc.close();
    },
  );

  test(
    '30s staleness guard skips refreshRequested within 30s and refetches after',
    () async {
      final bloc = buildBloc();
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.initialLoadRequested(completion: c),
      );
      verify(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      ).called(1);

      fakeNow = fakeNow.add(const Duration(seconds: 15));
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.refreshRequested(completion: c),
      );
      verifyNever(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      );

      fakeNow = fakeNow.add(const Duration(seconds: 20));
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.refreshRequested(completion: c),
      );
      verify(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      ).called(1);
      await bloc.close();
    },
  );

  test(
    'hydrationVersion increments only on initial/locale load, never on typing/refresh/uploads',
    () async {
      const doc = CandidateDocumentEntity(
        id: 2,
        documentType: 'cv',
        fileUrl: 'https://cdn.example.invalid/cv.pdf',
      );
      when(
        () => repo.uploadDocument(
          documentType: any(named: 'documentType'),
          filePath: any(named: 'filePath'),
          onProgress: any(named: 'onProgress'),
          cancellation: any(named: 'cancellation'),
        ),
      ).thenAnswer((_) async => const Right(doc));

      final bloc = buildBloc();
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.initialLoadRequested(completion: c),
      );
      expect(bloc.state.hydrationVersion, 1);

      bloc
        ..add(const JobSeekerProfileEvent.languagesChanged(['Arabic']))
        ..add(const JobSeekerProfileEvent.skillsChanged(['Flutter']));
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.hydrationVersion, 1);

      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.refreshRequested(
          completion: c,
          force: true,
        ),
      );
      expect(bloc.state.hydrationVersion, 1);

      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.documentUploadRequested(
          slot: CandidateDocumentSlot.cv,
          filePath: 'cv.pdf',
          completion: c,
        ),
      );
      expect(bloc.state.hydrationVersion, 1);

      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.localeChanged(completion: c),
      );
      verify(repo.invalidateLookupsCache).called(1);
      expect(bloc.state.hydrationVersion, 2);
      await bloc.close();
    },
  );

  test(
    'connectivity and notification triggers are ignored while logged out or company session',
    () async {
      sessionActive = false;
      final bloc = buildBloc();
      connectivityController.add(null);
      notificationNotifier.value++;
      await Future<void>.delayed(Duration.zero);

      verifyNever(repo.getLookups);
      verifyNever(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      );
      await bloc.close();
    },
  );

  test(
    'sessionReset clears previous candidate state for logout -> next candidate login',
    () async {
      final bloc = buildBloc();
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.initialLoadRequested(completion: c),
      );
      expect(bloc.state.profileDetail?.name, 'Candidate A');

      bloc.add(const JobSeekerProfileEvent.sessionReset());
      await Future<void>.delayed(Duration.zero);

      expect(bloc.state.profileDetail, isNull);
      expect(bloc.state.hydrationVersion, 0);
      expect(bloc.state.languages, isEmpty);
      expect(bloc.state.uploadedCv, isNull);

      const candidateB = CandidateProfileDetailEntity(
        id: 2,
        name: 'Candidate B',
      );
      when(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      ).thenAnswer((_) async => const Right(candidateB));

      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.initialLoadRequested(completion: c),
      );
      expect(bloc.state.profileDetail?.name, 'Candidate B');
      await bloc.close();
    },
  );

  test(
    're-upload same slot cancels previous upload and ignores its late failure',
    () async {
      final firstCompleter =
          Completer<Either<JobSeekerFailure, CandidateDocumentEntity>>();
      final secondCompleter =
          Completer<Either<JobSeekerFailure, CandidateDocumentEntity>>();
      RequestCancellation? firstToken;
      var callCount = 0;

      when(
        () => repo.uploadDocument(
          documentType: any(named: 'documentType'),
          filePath: any(named: 'filePath'),
          onProgress: any(named: 'onProgress'),
          cancellation: any(named: 'cancellation'),
        ),
      ).thenAnswer((invocation) {
        callCount++;
        if (callCount == 1) {
          firstToken =
              invocation.namedArguments[#cancellation] as RequestCancellation?;
          return firstCompleter.future;
        }
        return secondCompleter.future;
      });

      final bloc = buildBloc();
      final c1 = Completer<void>();
      final c2 = Completer<void>();
      bloc.add(
        JobSeekerProfileEvent.documentUploadRequested(
          slot: CandidateDocumentSlot.personalPhoto,
          filePath: 'first.jpg',
          completion: c1,
        ),
      );
      await Future<void>.delayed(Duration.zero);

      bloc.add(
        JobSeekerProfileEvent.documentUploadRequested(
          slot: CandidateDocumentSlot.personalPhoto,
          filePath: 'second.jpg',
          completion: c2,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(firstToken?.isCancelled, isTrue);

      const secondDoc = CandidateDocumentEntity(
        id: 99,
        documentType: 'personal_photo',
        fileUrl: 'https://cdn.example.invalid/second.jpg',
      );
      secondCompleter.complete(const Right(secondDoc));
      await c2.future;

      firstCompleter.complete(
        const Left(
          JobSeekerFailure.server(
            statusCode: 500,
            backendMessage: 'Stale failure',
          ),
        ),
      );
      await c1.future;

      expect(bloc.state.uploadedPersonalPhoto, secondDoc);
      expect(bloc.state.localPersonalPhotoPath, 'second.jpg');
      expect(bloc.state.personalPhotoStatus, DocumentUploadStatus.success);
      expect(bloc.state.failure, isNull);
      await bloc.close();
    },
  );

  test(
    'sessionReset during in-flight upload cancels it and prevents late emission',
    () async {
      final uploadCompleter =
          Completer<Either<JobSeekerFailure, CandidateDocumentEntity>>();
      RequestCancellation? token;
      when(
        () => repo.uploadDocument(
          documentType: any(named: 'documentType'),
          filePath: any(named: 'filePath'),
          onProgress: any(named: 'onProgress'),
          cancellation: any(named: 'cancellation'),
        ),
      ).thenAnswer((invocation) {
        token =
            invocation.namedArguments[#cancellation] as RequestCancellation?;
        return uploadCompleter.future;
      });

      final bloc = buildBloc();
      final uploadDone = Completer<void>();
      bloc.add(
        JobSeekerProfileEvent.documentUploadRequested(
          slot: CandidateDocumentSlot.cv,
          filePath: 'old_candidate_cv.pdf',
          completion: uploadDone,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.cvStatus, DocumentUploadStatus.uploading);

      bloc.add(const JobSeekerProfileEvent.sessionReset());
      await Future<void>.delayed(Duration.zero);
      expect(token?.isCancelled, isTrue);
      expect(bloc.state.cvStatus, DocumentUploadStatus.initial);

      uploadCompleter.complete(
        const Right(
          CandidateDocumentEntity(
            id: 77,
            documentType: 'cv',
            fileUrl: 'https://cdn.example.invalid/leaked.pdf',
          ),
        ),
      );
      await uploadDone.future;

      expect(bloc.state.uploadedCv, isNull);
      expect(bloc.state.localCvPath, isNull);
      expect(bloc.state.cvStatus, DocumentUploadStatus.initial);
      await bloc.close();
    },
  );

  test(
    'resetJobSeekerProfileSessionIfActive does not instantiate lazy singleton before first use',
    () async {
      await sl.reset();
      var factoryCalls = 0;
      sl
        ..registerLazySingleton<JobSeekerRepository>(() => repo)
        ..registerLazySingleton<IInternetConnectionService>(
          () => internetService,
        )
        ..registerLazySingleton<JobSeekerProfileBloc>(() {
          factoryCalls++;
          return buildBloc();
        });

      resetJobSeekerProfileSessionIfActive();
      expect(factoryCalls, 0);
      await sl.reset();
    },
  );

  group('Task 9 connectivity auto-retry (initial load failure only)', () {
    test(
      'initial-load failure + connectivity restore triggers exactly one reload',
      () async {
        when(
          () => repo.getCandidateProfile(
            cancellation: any(named: 'cancellation'),
          ),
        ).thenAnswer(
          (_) async => const Left(JobSeekerFailure.network()),
        );

        final bloc = buildBloc();
        await dispatchAndWait(
          bloc,
          (c) => JobSeekerProfileEvent.initialLoadRequested(completion: c),
        );
        expect(bloc.state.profileFetchStatus, LoadingStatus.failure);
        verify(repo.getLookups).called(1);

        when(
          () => repo.getCandidateProfile(
            cancellation: any(named: 'cancellation'),
          ),
        ).thenAnswer((_) async => const Right(sampleProfile));

        connectivityController
          ..add(null)
          ..add(null);
        await Future<void>.delayed(Duration.zero);
        await Future<void>.delayed(Duration.zero);

        expect(bloc.state.profileFetchStatus, LoadingStatus.success);
        verify(repo.getLookups).called(1);
        await bloc.close();
      },
    );

    test('connectivity restore with no prior failure does nothing', () async {
      final bloc = buildBloc();
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.initialLoadRequested(completion: c),
      );
      expect(bloc.state.profileFetchStatus, LoadingStatus.success);
      verify(repo.getLookups).called(1);

      connectivityController.add(null);
      await Future<void>.delayed(Duration.zero);

      verifyNever(repo.getLookups);
      await bloc.close();
    });

    test('connectivity restore during in-flight load does nothing', () async {
      final profileCompleter =
          Completer<Either<JobSeekerFailure, CandidateProfileDetailEntity>>();
      when(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      ).thenAnswer((_) => profileCompleter.future);

      final bloc = buildBloc()
        ..add(const JobSeekerProfileEvent.initialLoadRequested());
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.profileFetchStatus, LoadingStatus.loading);
      verify(repo.getLookups).called(1);

      connectivityController.add(null);
      await Future<void>.delayed(Duration.zero);

      verifyNever(repo.getLookups);

      profileCompleter.complete(const Right(sampleProfile));
      await Future<void>.delayed(Duration.zero);
      await bloc.close();
    });

    test('sessionReset cancels pending connectivity retry', () async {
      when(
        () => repo.getCandidateProfile(cancellation: any(named: 'cancellation')),
      ).thenAnswer((_) async => const Left(JobSeekerFailure.network()));

      final bloc = buildBloc();
      await dispatchAndWait(
        bloc,
        (c) => JobSeekerProfileEvent.initialLoadRequested(completion: c),
      );
      expect(bloc.state.profileFetchStatus, LoadingStatus.failure);
      verify(repo.getLookups).called(1);

      bloc.add(const JobSeekerProfileEvent.sessionReset());
      await Future<void>.delayed(Duration.zero);
      expect(bloc.state.profileFetchStatus, LoadingStatus.initial);

      connectivityController.add(null);
      await Future<void>.delayed(Duration.zero);

      verifyNever(repo.getLookups);
      await bloc.close();
    });
  });
}
