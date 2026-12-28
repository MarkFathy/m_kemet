import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/bloc/app_event.dart';
import 'package:m_kemet/core/bloc/app_state.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/core/widgets/layout/floating_bottom_nav_bar.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_event.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/job_seeker/data/models/companies/company_listing_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/contact_requests/contact_request_model.dart';
import 'package:m_kemet/features/job_seeker/data/models/profile/candidate_profile_detail_model.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/paginated_companies_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/lookups/job_seeker_lookups_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/apply_to_company_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/get_companies_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/companies/get_company_detail_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/lookups/get_job_seeker_lookups_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/update_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/upload_candidate_document_usecase.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/upload_candidate_video_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/companies/bloc/companies_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/bloc/company_detail_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/company_detail_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/bloc/job_seeker_main_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/job_seeker_main_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_event.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/bloc/job_seeker_profile_state.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/job_seeker_profile_setup_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/request_status_page.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_event.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/bloc/notifications_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileBloc
    extends MockBloc<JobSeekerProfileEvent, JobSeekerProfileState>
    implements JobSeekerProfileBloc {}

class _MockAuthBloc extends MockBloc<AuthEvent, AuthState>
    implements AuthBloc {}

class _MockCompaniesBloc extends MockBloc<CompaniesEvent, CompaniesState>
    implements CompaniesBloc {}

class _MockCompanyDetailBloc
    extends MockBloc<CompanyDetailEvent, CompanyDetailState>
    implements CompanyDetailBloc {}

class _MockNotificationsBloc
    extends MockBloc<NotificationsEvent, NotificationsState>
    implements NotificationsBloc {}

class _MockAppBloc extends MockBloc<AppEvent, AppState> implements AppBloc {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

class _MockJobSeekerRepository extends Mock implements JobSeekerRepository {}

class _MockGetCandidateProfile extends Mock
    implements GetCandidateProfileUseCase {}

void main() {
  late _MockProfileBloc profileBloc;
  late _MockAuthBloc authBloc;
  late _MockCompaniesBloc companiesBloc;
  late _MockCompanyDetailBloc companyDetailBloc;
  late _MockNotificationsBloc notificationsBloc;
  late _MockAppBloc appBloc;
  late _MockInternetService internetService;
  late _MockGetCandidateProfile getProfileUseCase;

  setUpAll(() {
    registerFallbackValue(const CompaniesEvent.fetchRequested());
    registerFallbackValue(const GetCandidateProfileParams());
  });

  setUp(() async {
    await sl.reset();
    profileBloc = _MockProfileBloc();
    authBloc = _MockAuthBloc();
    companiesBloc = _MockCompaniesBloc();
    companyDetailBloc = _MockCompanyDetailBloc();
    notificationsBloc = _MockNotificationsBloc();
    appBloc = _MockAppBloc();
    internetService = _MockInternetService();
    getProfileUseCase = _MockGetCandidateProfile();

    when(() => profileBloc.close()).thenAnswer((_) async {});
    when(() => profileBloc.state).thenReturn(
      const JobSeekerProfileState(
        lookupsStatus: LoadingStatus.success,
        profileFetchStatus: LoadingStatus.success,
      ),
    );

    when(() => authBloc.close()).thenAnswer((_) async {});
    when(() => authBloc.state).thenReturn(const AuthState());
    when(() => authBloc.getProfile()).thenAnswer((_) async {});

    when(() => companiesBloc.close()).thenAnswer((_) async {});
    when(() => companiesBloc.state).thenReturn(const CompaniesState());

    when(() => companyDetailBloc.close()).thenAnswer((_) async {});
    when(
      () => companyDetailBloc.fetchDetail(isRefresh: any(named: 'isRefresh')),
    ).thenAnswer((_) async {});

    when(() => notificationsBloc.close()).thenAnswer((_) async {});
    when(() => notificationsBloc.state).thenReturn(const NotificationsState());
    when(() => notificationsBloc.loadNotifications()).thenAnswer((_) async {});
    when(() => notificationsBloc.loadNotificationStatus())
        .thenAnswer((_) async {});

    when(() => appBloc.close()).thenAnswer((_) async {});
    when(() => appBloc.state).thenReturn(const AppState(locale: Locale('ar')));

    when(
      () => internetService.connectivityRestoredStream,
    ).thenAnswer((_) => const Stream.empty());

    sl
      ..registerFactoryParam<JobSeekerMainBloc, int, void>(
        (initialIndex, _) => JobSeekerMainBloc(initialIndex: initialIndex),
      )
      ..registerFactory<JobSeekerProfileBloc>(() => profileBloc)
      ..registerFactory<AuthBloc>(() => authBloc)
      ..registerFactory<CompaniesBloc>(() => companiesBloc)
      ..registerFactoryParam<CompanyDetailBloc, int, CompanyListingEntity?>(
        (_, _) => companyDetailBloc,
      )
      ..registerLazySingleton<NotificationsBloc>(() => notificationsBloc)
      ..registerLazySingleton<AppBloc>(() => appBloc)
      ..registerLazySingleton<IInternetConnectionService>(() => internetService)
      ..registerLazySingleton<GetCandidateProfileUseCase>(
        () => getProfileUseCase,
      )
      ..registerFactoryParam<RequestStatusBloc, RequestApprovalStatus, void>(
        (initialStatus, _) => RequestStatusBloc(
          getCandidateProfileUseCase: sl(),
          internetConnectionService: sl(),
          initialStatus: initialStatus,
        ),
      );
  });

  tearDown(() async => sl.reset());

  Widget wrap(Widget child, {Locale locale = const Locale('ar')}) =>
      BlocProvider<AppBloc>.value(
        value: appBloc,
        child: MaterialApp(
          theme: AppTheme.light,
          locale: locale,
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: child,
        ),
      );

  group('Review Focus 1: Typing & selection survive unrelated upload updates', () {
    testWidgets(
      'JobSeekerProfileSetupPage preserves text and cursor selection across upload state emissions',
      (tester) async {
        final controller = StreamController<JobSeekerProfileState>.broadcast();
        addTearDown(controller.close);

        const baseState = JobSeekerProfileState(
          lookupsStatus: LoadingStatus.success,
          profileFetchStatus: LoadingStatus.success,
        );
        when(() => profileBloc.state).thenReturn(baseState);
        whenListen(profileBloc, controller.stream, initialState: baseState);

        await tester.pumpWidget(wrap(const JobSeekerProfileSetupPage()));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        // Editable TextFormFields inside ProfessionalDataSection:
        // index 1 is specialization (0=profession readOnly, 1=specialization editable).
        final specializationFinder = find.byType(EditableText).at(1);
        final editableBefore = tester.widget<EditableText>(specializationFinder);
        editableBefore.controller.value = const TextEditingValue(
          text: 'Flutter Dev',
          selection: TextSelection.collapsed(offset: 4),
        );
        await tester.pump();

        // Emit unrelated upload status and video progress ticks.
        controller.add(
          baseState.copyWith(
            cvStatus: DocumentUploadStatus.uploading,
            videoStatus: DocumentUploadStatus.uploading,
            videoUploadProgress: 0.4,
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));

        final editableAfter = tester.widget<EditableText>(specializationFinder);
        expect(editableAfter.controller.text, 'Flutter Dev');
        expect(
          editableAfter.controller.selection,
          const TextSelection.collapsed(offset: 4),
        );
      },
    );
  });

  group('Review Focus 2: Current CompanyDetail & MainScreen rendering', () {
    testWidgets(
      'CompanyDetailPage renders header and updates action bar when isApplying toggles',
      (tester) async {
        final controller = StreamController<CompanyDetailState>.broadcast();
        addTearDown(controller.close);

        const company = CompanyListingEntity(
          id: 7,
          companyName: 'Nile Engineering',
          industry: 'Construction',
        );
        const initial = CompanyDetailState(
          companyId: 7,
          company: company,
          status: CompanyDetailStatus.success,
          canApply: true,
        );
        when(() => companyDetailBloc.state).thenReturn(initial);
        whenListen(
          companyDetailBloc,
          controller.stream,
          initialState: initial,
        );

        await tester.pumpWidget(wrap(CompanyDetailPage(company: company)));
        await tester.pump();

        expect(find.text('Nile Engineering'), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsNothing);

        controller.add(initial.copyWith(isApplying: true));
        // Flush the broadcast stream microtask before pumping the rebuilt frame.
        await tester.runAsync(() => Future<void>.delayed(Duration.zero));
        await tester.pump();

        expect(find.text('Nile Engineering'), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      },
    );

    testWidgets(
      'JobSeekerMainPage hosts 3 tabs in IndexedStack with FloatingBottomNavBar',
      (tester) async {
        await tester.pumpWidget(wrap(const JobSeekerMainPage()));
        await tester.pump();

        expect(find.byType(IndexedStack), findsOneWidget);
        expect(find.byType(FloatingBottomNavBar), findsOneWidget);
      },
    );
  });

  group('Review Focus 3: Polymorphic backend JSON parsing', () {
    test('CandidateProfileDetailModel handles nested data.profile, string IDs, and API status words', () {
      final entity = CandidateProfileDetailModel.fromJson({
        'status': 'success',
        'data': {
          'profile': {
            'id': '42',
            'full_name': 'Omar',
            'profession': {'id': '9', 'title': 'Civil Engineer'},
            'target_countries': [
              {'id': '1'},
              2,
            ],
            'approval_status': 'pending',
            'can_apply': '0',
          },
        },
      }).toEntity();

      expect(entity.id, 42);
      expect(entity.name, 'Omar');
      expect(entity.professionId, 9);
      expect(entity.targetCountryIds, [1, 2]);
      expect(entity.status, 'pending');
      expect(entity.canApply, isFalse);
    });

    test('CompanyListingModel and ContactRequestModel handle string IDs and aliases', () {
      final company = CompanyListingModel.fromJson({
        'id': '15',
        'company_name': 'Cairo Tech',
        'has_applied': '1',
      });
      expect(company.id, 15);
      expect(company.companyName, 'Cairo Tech');
      expect(company.hasApplied, isTrue);

      final request = ContactRequestModel.fromJson({
        'id': '7',
        'company': {'id': '3', 'name': 'Sphinx LLC'},
        'notes': 'Call us',
      });
      expect(request.id, 7);
      expect(request.employerId, 3);
      expect(request.employerName, 'Sphinx LLC');
      expect(request.message, 'Call us');
    });
  });

  group('Review Focus 4: AR RTL & EN LTR responsive smoke matrix', () {
    for (final locale in const [Locale('ar'), Locale('en')]) {
      for (final size in const [Size(320, 568), Size(768, 1024)]) {
        testWidgets(
          'CompanyDetailPage & RequestStatusPage render overflow-free in ${locale.languageCode} at ${size.width.toInt()}x${size.height.toInt()}',
          (tester) async {
            tester.view.physicalSize = size;
            tester.view.devicePixelRatio = 1.0;
            addTearDown(() {
              tester.view.resetPhysicalSize();
              tester.view.resetDevicePixelRatio();
            });

            const company = CompanyListingEntity(
              id: 7,
              companyName: 'Nile Engineering',
              industry: 'Construction',
            );
            when(() => companyDetailBloc.state).thenReturn(
              const CompanyDetailState(
                companyId: 7,
                company: company,
                status: CompanyDetailStatus.success,
                canApply: true,
              ),
            );

            await tester.pumpWidget(
              wrap(CompanyDetailPage(company: company), locale: locale),
            );
            await tester.pump();
            expect(tester.takeException(), isNull);

            when(
              () => getProfileUseCase(any()),
            ).thenAnswer(
              (_) async => const Right(
                CandidateProfileDetailEntity(id: 1, status: 'pending'),
              ),
            );
            await tester.pumpWidget(
              wrap(const RequestStatusPage(), locale: locale),
            );
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
          },
        );
      }
    }
  });

  group('Review Focus 5: Closing Blocs cancels in-flight requests safely', () {
    test('CompaniesBloc, CompanyDetailBloc, and JobSeekerProfileBloc close cleanly during in-flight fetch', () async {
      final repo = _MockJobSeekerRepository();
      final pendingCompanies =
          Completer<PaginatedCompaniesEntity>();
      final pendingCompany = Completer<CompanyListingEntity>();
      final pendingProfile = Completer<CandidateProfileDetailEntity>();

      when(
        () => repo.getCompanies(
          page: any(named: 'page'),
          perPage: any(named: 'perPage'),
          cancellation: any(named: 'cancellation'),
        ),
      ).thenAnswer((_) async => Right(await pendingCompanies.future));

      when(
        () => repo.getCompanyDetail(
          any(),
          cancellation: any(named: 'cancellation'),
        ),
      ).thenAnswer((_) async => Right(await pendingCompany.future));

      when(
        () => repo.getCandidateProfile(
          cancellation: any(named: 'cancellation'),
        ),
      ).thenAnswer((_) async => Right(await pendingProfile.future));

      when(repo.getLookups).thenAnswer(
        (_) async => const Right(
          JobSeekerLookupsEntity(
            professions: [],
            experienceLevels: [],
            qualifications: [],
            countries: [],
          ),
        ),
      );

      final cBloc = CompaniesBloc(
        getCompaniesUseCase: GetCompaniesUseCase(repo),
        internetConnectionService: internetService,
      );
      final dBloc = CompanyDetailBloc(
        getCompanyDetailUseCase: GetCompanyDetailUseCase(repo),
        getCandidateProfileUseCase: GetCandidateProfileUseCase(repo),
        applyToCompanyUseCase: ApplyToCompanyUseCase(repo),
        internetConnectionService: internetService,
        companyId: 1,
      );
      final pBloc = JobSeekerProfileBloc(
        getJobSeekerLookupsUseCase: GetJobSeekerLookupsUseCase(repo),
        getCandidateProfileUseCase: GetCandidateProfileUseCase(repo),
        updateCandidateProfileUseCase: UpdateCandidateProfileUseCase(repo),
        uploadCandidateDocumentUseCase: UploadCandidateDocumentUseCase(repo),
        uploadCandidateVideoUseCase: UploadCandidateVideoUseCase(repo),
        internetConnectionService: internetService,
        notificationTrigger: ValueNotifier<int>(0),
      );

      final cFuture = cBloc.fetch();
      final dFuture = dBloc.fetchDetail();
      final pCompleter = Completer<void>();
      pBloc.add(
        JobSeekerProfileEvent.initialLoadRequested(completion: pCompleter),
      );
      final pFuture = pCompleter.future;

      await Future<void>.delayed(Duration.zero);

      await cBloc.close();
      await dBloc.close();
      await pBloc.close();

      pendingCompanies.complete(
        const PaginatedCompaniesEntity(
          companies: [],
          currentPage: 1,
          hasMore: false,
        ),
      );
      pendingCompany.complete(
        const CompanyListingEntity(id: 1, companyName: 'Test'),
      );
      pendingProfile.complete(const CandidateProfileDetailEntity(id: 1));

      await Future.wait([cFuture, dFuture, pFuture]);

      expect(cBloc.isClosed, isTrue);
      expect(dBloc.isClosed, isTrue);
      expect(pBloc.isClosed, isTrue);
    });
  });
}
