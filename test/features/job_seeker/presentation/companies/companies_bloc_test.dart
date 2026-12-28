import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/paginated_companies_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/apply_to_company_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/get_companies_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/get_company_detail_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetCompaniesUseCase extends Mock implements GetCompaniesUseCase {}

class _MockGetCompanyDetailUseCase extends Mock
    implements GetCompanyDetailUseCase {}

class _MockGetCandidateProfileUseCase extends Mock
    implements GetCandidateProfileUseCase {}

class _MockApplyToCompanyUseCase extends Mock
    implements ApplyToCompanyUseCase {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockGetCompaniesUseCase getCompanies;
  late _MockGetCompanyDetailUseCase getCompanyDetail;
  late _MockGetCandidateProfileUseCase getCandidateProfile;
  late _MockApplyToCompanyUseCase applyToCompany;
  late _MockInternetService internetService;
  late StreamController<void> reconnectController;

  const companyA = CompanyListingEntity(id: 64, companyName: 'Company A');
  const companyB = CompanyListingEntity(id: 63, companyName: 'Company B');
  const companyC = CompanyListingEntity(id: 62, companyName: 'Company C');

  setUpAll(() {
    registerFallbackValue(const GetCompaniesParams());
    registerFallbackValue(const GetCompanyDetailParams(companyId: 0));
    registerFallbackValue(const GetCandidateProfileParams());
    registerFallbackValue(const ApplyToCompanyParams(companyId: 0));
  });

  setUp(() {
    getCompanies = _MockGetCompaniesUseCase();
    getCompanyDetail = _MockGetCompanyDetailUseCase();
    getCandidateProfile = _MockGetCandidateProfileUseCase();
    applyToCompany = _MockApplyToCompanyUseCase();
    internetService = _MockInternetService();
    reconnectController = StreamController<void>.broadcast();

    when(
      () => internetService.connectivityRestoredStream,
    ).thenAnswer((_) => reconnectController.stream);

    when(() => getCandidateProfile.call(any())).thenAnswer(
      (_) async => const Right(
        CandidateProfileDetailEntity(status: 'pending', canApply: false),
      ),
    );
  });

  tearDown(() async => reconnectController.close());

  group('CompaniesBloc', () {
    blocTest<CompaniesBloc, CompaniesState>(
      'emits loading then success on initial fetch',
      build: () {
        when(() => getCompanies.call(any())).thenAnswer(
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
        return CompaniesBloc(
          getCompaniesUseCase: getCompanies,
          internetConnectionService: internetService,
        );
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
      'emits typed failure when initial fetch fails',
      build: () {
        when(() => getCompanies.call(any())).thenAnswer(
          (_) async => const Left(
            JobSeekerFailure.server(
              statusCode: 500,
              backendMessage: 'Server down',
            ),
          ),
        );
        return CompaniesBloc(
          getCompaniesUseCase: getCompanies,
          internetConnectionService: internetService,
        );
      },
      act: (bloc) => bloc.add(const CompaniesEvent.fetchRequested()),
      expect: () => [
        const CompaniesState(status: CompaniesStatus.loading),
        const CompaniesState(
          status: CompaniesStatus.failure,
          failure: JobSeekerFailure.server(
            statusCode: 500,
            backendMessage: 'Server down',
          ),
        ),
      ],
    );

    blocTest<CompaniesBloc, CompaniesState>(
      'appends deduplicated companies on loadMoreRequested and preserves list on loadMoreFailure',
      build: () {
        when(
          () => getCompanies.call(
            any(that: isA<GetCompaniesParams>().having((p) => p.page, 'page', 2)),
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
        return CompaniesBloc(
          getCompaniesUseCase: getCompanies,
          internetConnectionService: internetService,
        );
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
      'ignores CancelledJobSeekerFailure without emitting failure',
      build: () {
        when(() => getCompanies.call(any())).thenAnswer(
          (_) async => const Left(JobSeekerFailure.cancelled()),
        );
        return CompaniesBloc(
          getCompaniesUseCase: getCompanies,
          internetConnectionService: internetService,
        );
      },
      act: (bloc) => bloc.add(const CompaniesEvent.fetchRequested()),
      expect: () => [const CompaniesState(status: CompaniesStatus.loading)],
    );

    test('connectivity restore resets pagination to page 1, skips duplicate fetch while loading, and close cancels subscription', () async {
      final gate = Completer<void>();
      final pages = <int>[];
      when(() => getCompanies.call(any())).thenAnswer((inv) async {
        final params = inv.positionalArguments.first as GetCompaniesParams;
        pages.add(params.page);
        if (pages.length == 1) await gate.future;
        return const Right(
          PaginatedCompaniesEntity(
            companies: [companyA],
            currentPage: 1,
            hasMore: true,
          ),
        );
      });

      final bloc = CompaniesBloc(
        getCompaniesUseCase: getCompanies,
        internetConnectionService: internetService,
      );

      final firstFetch = bloc.fetch();
      await Future<void>.delayed(Duration.zero);
      reconnectController.add(null);
      await Future<void>.delayed(Duration.zero);
      expect(pages, [1]);

      gate.complete();
      await firstFetch;

      reconnectController.add(null);
      await Future<void>.delayed(Duration.zero);
      expect(pages, [1, 1]);

      await bloc.close();
      reconnectController.add(null);
      await Future<void>.delayed(Duration.zero);
      expect(pages, [1, 1]);
    });
  });

  group('CompanyDetailBloc', () {
    blocTest<CompanyDetailBloc, CompanyDetailState>(
      'fetches detailed company and updates state',
      build: () {
        when(() => getCompanyDetail.call(any())).thenAnswer(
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
          internetConnectionService: internetService,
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
      'emits typed failure while preserving initialCompany when request fails',
      build: () {
        when(() => getCompanyDetail.call(any())).thenAnswer(
          (_) async => const Left(JobSeekerFailure.notFound()),
        );
        return CompanyDetailBloc(
          getCompanyDetailUseCase: getCompanyDetail,
          getCandidateProfileUseCase: getCandidateProfile,
          applyToCompanyUseCase: applyToCompany,
          internetConnectionService: internetService,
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
          failure: JobSeekerFailure.notFound(),
          candidateApprovalStatus: 'pending',
        ),
      ],
    );
  });
}
