import 'package:bloc_test/bloc_test.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/candidate_profile_detail_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/paginated_companies_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/apply_to_company_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_candidate_profile_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_companies_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_company_detail_usecase.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_event.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/companies_state.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_bloc.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_event.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/bloc/company_detail_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetCompaniesUseCase extends Mock implements GetCompaniesUseCase {}

class _MockGetCompanyDetailUseCase extends Mock
    implements GetCompanyDetailUseCase {}

class _MockGetCandidateProfileUseCase extends Mock
    implements GetCandidateProfileUseCase {}

class _MockApplyToCompanyUseCase extends Mock
    implements ApplyToCompanyUseCase {}

void main() {
  late _MockGetCompaniesUseCase getCompanies;
  late _MockGetCompanyDetailUseCase getCompanyDetail;
  late _MockGetCandidateProfileUseCase getCandidateProfile;
  late _MockApplyToCompanyUseCase applyToCompany;

  const companyA = CompanyListingEntity(id: 64, companyName: 'Company A');
  const companyB = CompanyListingEntity(id: 63, companyName: 'Company B');
  const companyC = CompanyListingEntity(id: 62, companyName: 'Company C');

  setUpAll(() {
    registerFallbackValue(const GetCompaniesParams());
    registerFallbackValue(CancelToken());
  });

  setUp(() {
    getCompanies = _MockGetCompaniesUseCase();
    getCompanyDetail = _MockGetCompanyDetailUseCase();
    getCandidateProfile = _MockGetCandidateProfileUseCase();
    applyToCompany = _MockApplyToCompanyUseCase();

    when(
      () => getCandidateProfile.call(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const Right(
        CandidateProfileDetailEntity(status: 'pending', canApply: false),
      ),
    );
  });

  group('CompaniesBloc', () {
    blocTest<CompaniesBloc, CompaniesState>(
      'emits loading then success on initial fetch',
      build: () {
        when(
          () => getCompanies.call(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => const Right(
            PaginatedCompaniesEntity(
              companies: [companyA, companyB],
              currentPage: 1,
              lastPage: 2,
              total: 3,
              hasMore: true,
            ),
          ),
        );
        return CompaniesBloc(getCompaniesUseCase: getCompanies);
      },
      act: (bloc) => bloc.add(const CompaniesEvent.fetchRequested()),
      expect: () => [
        const CompaniesState(status: CompaniesStatus.loading),
        const CompaniesState(
          status: CompaniesStatus.success,
          companies: [companyA, companyB],
          totalCompanies: 3,
        ),
      ],
    );

    blocTest<CompaniesBloc, CompaniesState>(
      'emits failure when initial fetch returns ServerFailure',
      build: () {
        when(
          () => getCompanies.call(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async =>
              const Left(ServerFailure(ServerException(500, 'Server down', null))),
        );
        return CompaniesBloc(getCompaniesUseCase: getCompanies);
      },
      act: (bloc) => bloc.add(const CompaniesEvent.fetchRequested()),
      expect: () => [
        const CompaniesState(status: CompaniesStatus.loading),
        const CompaniesState(
          status: CompaniesStatus.failure,
          errorMessage: 'Server down',
        ),
      ],
    );

    blocTest<CompaniesBloc, CompaniesState>(
      'appends deduplicated companies on loadMoreRequested',
      build: () {
        when(
          () => getCompanies.call(
            any(that: isA<GetCompaniesParams>().having((p) => p.page, 'page', 2)),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const Right(
            PaginatedCompaniesEntity(
              companies: [companyB, companyC],
              currentPage: 2,
              lastPage: 2,
              total: 3,
              hasMore: false,
            ),
          ),
        );
        return CompaniesBloc(getCompaniesUseCase: getCompanies);
      },
      seed: () => const CompaniesState(
        status: CompaniesStatus.success,
        companies: [companyA, companyB],
        totalCompanies: 3,
      ),
      act: (bloc) => bloc.add(const CompaniesEvent.loadMoreRequested()),
      expect: () => [
        const CompaniesState(
          status: CompaniesStatus.success,
          companies: [companyA, companyB],
          totalCompanies: 3,
          isLoadingMore: true,
        ),
        const CompaniesState(
          status: CompaniesStatus.success,
          companies: [companyA, companyB, companyC],
          currentPage: 2,
          hasMore: false,
          totalCompanies: 3,
        ),
      ],
    );

    blocTest<CompaniesBloc, CompaniesState>(
      'ignores CancelledException without emitting failure',
      build: () {
        when(
          () => getCompanies.call(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => const Left(ServerFailure(CancelledException())),
        );
        return CompaniesBloc(getCompaniesUseCase: getCompanies);
      },
      act: (bloc) => bloc.add(const CompaniesEvent.fetchRequested()),
      expect: () => [const CompaniesState(status: CompaniesStatus.loading)],
    );
  });

  group('CompanyDetailBloc', () {
    blocTest<CompanyDetailBloc, CompanyDetailState>(
      'fetches detailed company and updates state',
      build: () {
        when(
          () => getCompanyDetail.call(
            64,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const Right(
            CompanyListingEntity(
              id: 64,
              companyName: 'Company A',
              industry: 'Healthcare',
            ),
          ),
        );
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getCompanyDetail,
          getCandidateProfileUseCase: getCandidateProfile,
          applyToCompanyUseCase: applyToCompany,
          companyId: 64,
          initialCompany: companyA,
        );
      },
      act: (bloc) => bloc.add(const CompanyDetailEvent.fetchRequested()),
      expect: () => [
        const CompanyDetailState(
          companyId: 64,
          company: companyA,
          status: CompanyDetailStatus.loading,
        ),
        const CompanyDetailState(
          companyId: 64,
          company: CompanyListingEntity(
            id: 64,
            companyName: 'Company A',
            industry: 'Healthcare',
          ),
          status: CompanyDetailStatus.success,
          candidateApprovalStatus: 'pending',
        ),
      ],
    );

    blocTest<CompanyDetailBloc, CompanyDetailState>(
      'emits failure while preserving initialCompany when request fails',
      build: () {
        when(
          () => getCompanyDetail.call(
            63,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async =>
              const Left(ServerFailure(ServerException(404, 'Not found', null))),
        );
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getCompanyDetail,
          getCandidateProfileUseCase: getCandidateProfile,
          applyToCompanyUseCase: applyToCompany,
          companyId: 63,
          initialCompany: companyB,
        );
      },
      act: (bloc) => bloc.add(const CompanyDetailEvent.fetchRequested()),
      expect: () => [
        const CompanyDetailState(
          companyId: 63,
          company: companyB,
          status: CompanyDetailStatus.loading,
        ),
        const CompanyDetailState(
          companyId: 63,
          company: companyB,
          status: CompanyDetailStatus.failure,
          errorMessage: 'Not found',
          candidateApprovalStatus: 'pending',
        ),
      ],
    );

    blocTest<CompanyDetailBloc, CompanyDetailState>(
      'sets canApply=true when candidate is approved and applies successfully',
      build: () {
        when(
          () => getCandidateProfile.call(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => const Right(
            CandidateProfileDetailEntity(status: 'approved', canApply: true),
          ),
        );
        when(
          () => getCompanyDetail.call(
            64,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const Right(companyA));
        when(
          () => applyToCompany.call(64, notes: any(named: 'notes')),
        ).thenAnswer((_) async => const Right(null));
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getCompanyDetail,
          getCandidateProfileUseCase: getCandidateProfile,
          applyToCompanyUseCase: applyToCompany,
          companyId: 64,
          initialCompany: companyA,
        );
      },
      act: (bloc) async {
        bloc.add(const CompanyDetailEvent.fetchRequested());
        await Future<void>.delayed(Duration.zero);
        bloc.add(const CompanyDetailEvent.applyRequested(notes: 'Ready now'));
      },
      expect: () => [
        const CompanyDetailState(
          companyId: 64,
          company: companyA,
          status: CompanyDetailStatus.loading,
        ),
        const CompanyDetailState(
          companyId: 64,
          company: companyA,
          status: CompanyDetailStatus.success,
          canApply: true,
          candidateApprovalStatus: 'approved',
        ),
        const CompanyDetailState(
          companyId: 64,
          company: companyA,
          status: CompanyDetailStatus.success,
          canApply: true,
          candidateApprovalStatus: 'approved',
          isApplying: true,
        ),
        CompanyDetailState(
          companyId: 64,
          company: companyA.copyWith(hasApplied: true),
          status: CompanyDetailStatus.success,
          canApply: true,
          candidateApprovalStatus: 'approved',
          applySuccess: true,
        ),
      ],
    );
  });
}
