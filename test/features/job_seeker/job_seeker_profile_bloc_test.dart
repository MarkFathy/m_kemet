import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_document_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/update_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/upload_candidate_document_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/upload_candidate_video_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/job_seeker_profile_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockJobSeekerRepository extends Mock implements JobSeekerRepository {}

void main() {
  setUpAll(() async {
    await S.load(const Locale('en'));
    registerFallbackValue(File('dummy'));
  });

  JobSeekerProfileBloc buildBloc(_MockJobSeekerRepository repo) =>
      JobSeekerProfileBloc(
        getJobSeekerLookupsUseCase: GetJobSeekerLookupsUseCase(repo),
        getCandidateProfileUseCase: GetCandidateProfileUseCase(repo),
        updateCandidateProfileUseCase: UpdateCandidateProfileUseCase(repo),
        uploadCandidateDocumentUseCase: UploadCandidateDocumentUseCase(repo),
        uploadCandidateVideoUseCase: UploadCandidateVideoUseCase(repo),
      );

  void stubLookupsSuccess(_MockJobSeekerRepository repo) {
    when(repo.getProfessions).thenAnswer((_) async => const Right([]));
    when(repo.getExperienceLevels).thenAnswer((_) async => const Right([]));
    when(repo.getQualifications).thenAnswer((_) async => const Right([]));
    when(repo.getCountries).thenAnswer((_) async => const Right([]));
    when(repo.getGenders).thenAnswer((_) async => const Right([]));
  }

  test(
    'loadInitialData emits profileFetchStatus.failure when profile returns 500',
    () async {
      final repo = _MockJobSeekerRepository();
      stubLookupsSuccess(repo);
      when(
        () => repo.getCandidateProfile(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const Left(
          ServerFailure(ServerException(500, 'Server error', null)),
        ),
      );

      final bloc = buildBloc(repo);
      await bloc.loadInitialData();

      expect(bloc.state.profileFetchStatus, LoadingStatus.failure);
      expect(bloc.state.errorMessage, 'Server error');
      await bloc.close();
    },
  );

  test(
    'loadInitialData emits profileFetchStatus.success with null profileDetail on 404',
    () async {
      final repo = _MockJobSeekerRepository();
      stubLookupsSuccess(repo);
      when(
        () => repo.getCandidateProfile(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const Left(
          ServerFailure(NotFoundException(404, 'Not found', null)),
        ),
      );

      final bloc = buildBloc(repo);
      await bloc.loadInitialData();

      expect(bloc.state.profileFetchStatus, LoadingStatus.success);
      expect(bloc.state.profileDetail, isNull);
      await bloc.close();
    },
  );

  test(
    'failed re-upload preserves previously uploaded document and clears uploading flag',
    () async {
      final repo = _MockJobSeekerRepository();
      const existingDoc = CandidateDocumentEntity(
        id: 1,
        documentType: 'personal_photo',
        fileUrl: 'https://m-kemet.aqarmousa.com/photo.jpg',
      );
      when(
        () => repo.uploadDocument(
          documentType: any(named: 'documentType'),
          file: any(named: 'file'),
          onSendProgress: any(named: 'onSendProgress'),
        ),
      ).thenAnswer((_) async => const Right(existingDoc));

      final bloc = buildBloc(repo);
      await bloc.uploadPersonalPhoto(File('old.jpg'));
      expect(bloc.state.uploadedPersonalPhoto, existingDoc);

      when(
        () => repo.uploadDocument(
          documentType: any(named: 'documentType'),
          file: any(named: 'file'),
          onSendProgress: any(named: 'onSendProgress'),
        ),
      ).thenAnswer(
        (_) async => const Left(
          ServerFailure(ServerException(500, 'Upload failed', null)),
        ),
      );

      await bloc.uploadPersonalPhoto(File('new.jpg'));

      expect(bloc.state.uploadedPersonalPhoto, existingDoc);
      expect(bloc.state.personalPhotoStatus, DocumentUploadStatus.failure);
      expect(bloc.state.isAnyDocumentUploading, isFalse);
      expect(bloc.state.errorMessage, 'Upload failed');
      await bloc.close();
    },
  );
}
