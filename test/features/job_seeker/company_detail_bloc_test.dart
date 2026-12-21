import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/apply_to_company_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/get_company_detail_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/bloc/company_detail_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/bloc/company_detail_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetCompanyDetail extends Mock implements GetCompanyDetailUseCase {}

class _MockGetProfile extends Mock implements GetCandidateProfileUseCase {}

class _MockApply extends Mock implements ApplyToCompanyUseCase {}

void main() {
  late _MockGetCompanyDetail getDetail;
  late _MockGetProfile getProfile;
  late _MockApply applyUseCase;

  setUp(() {
    getDetail = _MockGetCompanyDetail();
    getProfile = _MockGetProfile();
    applyUseCase = _MockApply();
  });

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
        when(
          () => getDetail(10, cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => const Right(company));
        when(
          () => getProfile(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => const Right(eligibleProfile));
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getDetail,
          getCandidateProfileUseCase: getProfile,
          applyToCompanyUseCase: applyUseCase,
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
        when(
          () => applyUseCase(10, notes: 'Ready'),
        ).thenAnswer((_) async => const Right(null));
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getDetail,
          getCandidateProfileUseCase: getProfile,
          applyToCompanyUseCase: applyUseCase,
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
          isApplying: false,
          applySuccess: true,
        ),
      ],
    );

    blocTest<CompanyDetailBloc, CompanyDetailState>(
      'applyToCompany marks hasApplied on ConflictException',
      build: () {
        when(() => applyUseCase(10, notes: any(named: 'notes'))).thenAnswer(
          (_) async => const Left(
            ServerFailure(ConflictException(409, 'Already applied', null)),
          ),
        );
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getDetail,
          getCandidateProfileUseCase: getProfile,
          applyToCompanyUseCase: applyUseCase,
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
          isApplying: false,
          applySuccess: false,
          applyErrorMessage: 'Already applied',
        ),
      ],
    );
  });
}
