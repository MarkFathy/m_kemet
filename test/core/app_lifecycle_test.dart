import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/app.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/network/internet_connection_service.dart';
import 'package:m_kemet/core/services/cache_service.dart';
import 'package:m_kemet/core/services/notification_service.dart';
import 'package:m_kemet/features/onboarding/domain/usecases/onboarding/is_onboarding_completed_usecase.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockInternetConnectionService extends Mock
    implements IInternetConnectionService {}

class _MockIsOnboardingCompletedUseCase extends Mock
    implements IsOnboardingCompletedUseCase {}

void main() {
  const secureStorageChannel = MethodChannel(
    'plugins.it_nomads.com/flutter_secure_storage',
  );

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await CacheStorage.init(await SharedPreferences.getInstance());
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorageChannel, (_) async => null);

    await sl.reset();

    final mockConnection = _MockInternetConnectionService();
    when(() => mockConnection.currentState).thenReturn(NetworkState.connected);
    when(() => mockConnection.lastIssue).thenReturn(NetworkIssue.none);
    when(() => mockConnection.stateStream)
        .thenAnswer((_) => const Stream<NetworkState>.empty());

    final mockOnboarding = _MockIsOnboardingCompletedUseCase();
    when(mockOnboarding.call).thenAnswer((_) async => const Right(false));

    sl
      ..registerLazySingleton<AppBloc>(
        AppBloc.new,
        dispose: (bloc) => bloc.close(),
      )
      ..registerLazySingleton<IInternetConnectionService>(() => mockConnection)
      ..registerLazySingleton<NotificationService>(NotificationService.new)
      ..registerLazySingleton<IsOnboardingCompletedUseCase>(
        () => mockOnboarding,
      );
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secureStorageChannel, null);
    await sl.reset();
  });

  testWidgets('unmounting MyApp does not close the singleton AppBloc', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    final appBloc = sl<AppBloc>();
    expect(appBloc.isClosed, isFalse);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));

    expect(appBloc.isClosed, isFalse);
  });
}
