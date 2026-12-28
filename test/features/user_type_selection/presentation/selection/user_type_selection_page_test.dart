import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/bloc/app_bloc.dart';
import 'package:m_kemet/core/bloc/app_event.dart';
import 'package:m_kemet/core/bloc/app_state.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/theme/app_theme.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/bloc/user_type_bloc.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/bloc/user_type_event.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/bloc/user_type_state.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/user_type_selection_page.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/widgets/user_type_option_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockUserTypeBloc extends MockBloc<UserTypeEvent, UserTypeState>
    implements UserTypeBloc {}

class _MockAppBloc extends MockBloc<AppEvent, AppState> implements AppBloc {}

void main() {
  late _MockUserTypeBloc userTypeBloc;
  late _MockAppBloc appBloc;

  setUpAll(() {
    registerFallbackValue(const UserTypeEvent.selected(UserType.jobSeeker));
  });

  setUp(() async {
    await sl.reset();
    userTypeBloc = _MockUserTypeBloc();
    appBloc = _MockAppBloc();
    when(() => userTypeBloc.close()).thenAnswer((_) async {});
    when(() => appBloc.close()).thenAnswer((_) async {});
    when(() => appBloc.state).thenReturn(const AppState(locale: Locale('ar')));
    sl
      ..registerFactory<UserTypeBloc>(() => userTypeBloc)
      ..registerLazySingleton<AppBloc>(() => appBloc);
  });

  tearDown(() async => sl.reset());

  testWidgets(
    'UserTypeSelectionPage renders both option cards and handles selection/confirm',
    (tester) async {
      when(() => userTypeBloc.state).thenReturn(
        const UserTypeState(selectedUserType: UserType.jobSeeker),
      );

      await tester.pumpWidget(
        BlocProvider<AppBloc>.value(
          value: appBloc,
          child: MaterialApp(
            theme: AppTheme.light,
            locale: const Locale('ar'),
            supportedLocales: S.delegate.supportedLocales,
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const UserTypeSelectionPage(),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(UserTypeOptionCard), findsNWidgets(2));
      await tester.tap(find.byType(UserTypeOptionCard).last);
      verify(() => userTypeBloc.add(any(that: isA<UserTypeSelected>()))).called(1);

      await tester.tap(find.byType(ElevatedButton));
      verify(() => userTypeBloc.add(any(that: isA<UserTypeConfirmed>()))).called(1);
    },
  );
}
