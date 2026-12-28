import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/profile/candidate_profile_detail_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/profile/get_candidate_profile_usecase.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/bloc/request_status_bloc.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/request_status_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/approved_status_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/pending_status_card.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/widgets/rejected_status_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetProfile extends Mock implements GetCandidateProfileUseCase {}

class _MockInternetService extends Mock implements IInternetConnectionService {}

void main() {
  late _MockGetProfile getProfile;
  late _MockInternetService internetService;

  setUpAll(() {
    registerFallbackValue(const GetCandidateProfileParams());
  });

  setUp(() async {
    await sl.reset();
    getProfile = _MockGetProfile();
    internetService = _MockInternetService();
    when(() => internetService.connectivityRestoredStream)
        .thenAnswer((_) => const Stream.empty());

    sl
      ..registerLazySingleton<GetCandidateProfileUseCase>(() => getProfile)
      ..registerLazySingleton<IInternetConnectionService>(() => internetService)
      ..registerFactoryParam<RequestStatusBloc, RequestApprovalStatus, void>(
        (initialStatus, _) => RequestStatusBloc(
          getCandidateProfileUseCase: sl(),
          internetConnectionService: sl(),
          initialStatus: initialStatus,
        ),
      );
  });

  tearDown(() async => sl.reset());

  Widget wrap(Widget child) => MaterialApp(
    theme: AppTheme.light,
    locale: const Locale('ar'),
    supportedLocales: S.delegate.supportedLocales,
    localizationsDelegates: const [
      S.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: child,
  );

  testWidgets('RequestStatusPage renders PendingStatusCard when pending', (
    tester,
  ) async {
    when(() => getProfile(any())).thenAnswer(
      (_) async => const Right(
        CandidateProfileDetailEntity(id: 1, status: 'pending'),
      ),
    );
    await tester.pumpWidget(wrap(const RequestStatusPage()));
    await tester.pumpAndSettle();
    expect(find.byType(PendingStatusCard), findsOneWidget);
  });

  testWidgets('RequestStatusPage renders ApprovedStatusCard when approved', (
    tester,
  ) async {
    when(() => getProfile(any())).thenAnswer(
      (_) async => const Right(
        CandidateProfileDetailEntity(id: 1, status: 'approved'),
      ),
    );
    await tester.pumpWidget(
      wrap(const RequestStatusPage(initialStatus: RequestApprovalStatus.approved)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ApprovedStatusCard), findsOneWidget);
  });

  testWidgets('RequestStatusPage renders RejectedStatusCard when rejected', (
    tester,
  ) async {
    when(() => getProfile(any())).thenAnswer(
      (_) async => const Right(
        CandidateProfileDetailEntity(id: 1, status: 'rejected'),
      ),
    );
    await tester.pumpWidget(
      wrap(const RequestStatusPage(initialStatus: RequestApprovalStatus.rejected)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(RejectedStatusCard), findsOneWidget);
  });
}
