import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/themes/app_theme.dart';
import 'package:m_kemet/src/core/app_cubit/app_bloc.dart';
import 'package:m_kemet/src/core/app_cubit/app_state.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/navigation/route_generator.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/widgets/app_upgrade_alert.dart';
import 'package:m_kemet/src/core/widgets/internet_connection_wrapper.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<AppBloc>(
        create: (context) {
          final bloc = sl<AppBloc>();
          unawaited(bloc.loadSettings());
          return bloc;
        },
      ),
    ],
    child: BlocSelector<AppBloc, AppState, Locale>(
      selector: (state) => state.locale,
      builder: (context, locale) => MaterialApp(
        title: 'M Kemet',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        locale: locale,
        navigatorKey: Go.navigatorKey,
        builder: (context, child) => AppUpgradeAlert(
          child: InternetConnectionWrapper(
            child: child ?? const SizedBox.shrink(),
          ),
        ),
        initialRoute: NamedRoutes.splash.routeName,
        onGenerateRoute: RouterGenerator.getRoute,
        onUnknownRoute: (_) => RouterGenerator.undefineRoute(),
      ),
    ),
  );
}
