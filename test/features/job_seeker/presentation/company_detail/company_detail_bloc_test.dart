import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/apply_to_company_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/get_company_detail_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetCompanyDetail extends Mock implements GetCompanyDetailUseCase {}

class _MockGetProfile extends Mock implements GetCandidateProfileUseCase {}

class _MockApply extends Mock implements ApplyToCompanyUseCase {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockGetCompanyDetail getDetail;
  late _MockGetProfile getProfile;
  late _MockApply applyUseCase;
  late _MockInternetService internetService;
  late StreamController<void> reconnectController;

  setUpAll(() {
    registerFallbackValue(const GetCompanyDetailParams(companyId: 0));
    registerFallbackValue(const GetCandidateProfileParams());
    registerFallbackValue(const ApplyToCompanyParams(companyId: 0));
  });

  setUp(() {
    getDetail = _MockGetCompanyDetail();
    getProfile = _MockGetProfile();
    applyUseCase = _MockApply();
    internetService = _MockInternetService();
    reconnectController = StreamController<void>.broadcast();
    when(
      () => internetService.connectivityRestoredStream,
    ).thenAnswer((_) => reconnectController.stream);
  });

  tearDown(() async => reconnectController.close());

  const company = CompanyListingEntity(id: 10, companyName: 'Kemet Tech');
  const eligibleProfile = CandidateProfileDetailEntity(
    id: 1,
    status: 'approved',
    canApply: true,
  );

  group('CompanyDetailBloc', () {
    blocTest<CompanyDetailBloc, CompanyDetailState>(
      'fetchDetail loads company and candidate eligibility',
      build: () {
        when(() => getDetail(any()))
            .thenAnswer((_) async => const Right(company));
        when(() => getProfile(any()))
            .thenAnswer((_) async => const Right(eligibleProfile));
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getDetail,
          getCandidateProfileUseCase: getProfile,
          applyToCompanyUseCase: applyUseCase,
          internetConnectionService: internetService,
          companyId: 10,
        );
      },
      act: (bloc) => bloc.fetchDetail(),
      expect: () => [
        const CompanyDetailState(
          companyId: 10,
          status: CompanyDetailStatus.loading,
        ),
        const CompanyDetailState(
          companyId: 10,
          status: CompanyDetailStatus.success,
          company: company,
          canApply: true,
          candidateApprovalStatus: 'approved',
        ),
      ],
    );

    blocTest<CompanyDetailBloc, CompanyDetailState>(
      'applyToCompany sets applySuccess and marks company hasApplied when eligible',
      build: () {
        when(() => applyUseCase(any()))
            .thenAnswer((_) async => const Right(null));
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getDetail,
          getCandidateProfileUseCase: getProfile,
          applyToCompanyUseCase: applyUseCase,
          internetConnectionService: internetService,
          companyId: 10,
          initialCompany: company,
        );
      },
      seed: () => const CompanyDetailState(
        companyId: 10,
        company: company,
        status: CompanyDetailStatus.success,
        canApply: true,
      ),
      act: (bloc) => bloc.applyToCompany(notes: 'Ready'),
      expect: () => [
        const CompanyDetailState(
          companyId: 10,
          company: company,
          status: CompanyDetailStatus.success,
          canApply: true,
          isApplying: true,
        ),
        CompanyDetailState(
          companyId: 10,
          company: company.copyWith(hasApplied: true),
          status: CompanyDetailStatus.success,
          canApply: true,
          applySuccess: true,
        ),
      ],
    );

    blocTest<CompanyDetailBloc, CompanyDetailState>(
      'applyToCompany marks hasApplied and preserves backend message on ConflictJobSeekerFailure',
      build: () {
        when(() => applyUseCase(any())).thenAnswer(
          (_) async => const Left(
            JobSeekerFailure.conflict(backendMessage: 'Already applied'),
          ),
        );
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getDetail,
          getCandidateProfileUseCase: getProfile,
          applyToCompanyUseCase: applyUseCase,
          internetConnectionService: internetService,
          companyId: 10,
          initialCompany: company,
        );
      },
      seed: () => const CompanyDetailState(
        companyId: 10,
        company: company,
        status: CompanyDetailStatus.success,
        canApply: true,
      ),
      act: (bloc) => bloc.applyToCompany(),
      expect: () => [
        const CompanyDetailState(
          companyId: 10,
          company: company,
          status: CompanyDetailStatus.success,
          canApply: true,
          isApplying: true,
        ),
        CompanyDetailState(
          companyId: 10,
          company: company.copyWith(hasApplied: true),
          status: CompanyDetailStatus.success,
          canApply: true,
          applyFailure: const JobSeekerFailure.conflict(
            backendMessage: 'Already applied',
          ),
        ),
      ],
    );

    blocTest<CompanyDetailBloc, CompanyDetailState>(
      'ignores cancelled failure without emitting error state',
      build: () {
        when(() => getDetail(any()))
            .thenAnswer((_) async => const Left(JobSeekerFailure.cancelled()));
        when(() => getProfile(any()))
            .thenAnswer((_) async => const Left(JobSeekerFailure.cancelled()));
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getDetail,
          getCandidateProfileUseCase: getProfile,
          applyToCompanyUseCase: applyUseCase,
          internetConnectionService: internetService,
          companyId: 10,
        );
      },
      act: (bloc) => bloc.fetchDetail(),
      expect: () => [
        const CompanyDetailState(
          companyId: 10,
          status: CompanyDetailStatus.loading,
        ),
      ],
    );
  });
}
