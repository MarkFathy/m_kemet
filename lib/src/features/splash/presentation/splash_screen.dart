import 'dart:async';

import 'package:flutter_animate/flutter_animate.dart';
import 'package:m_kemet/gen/assets.gen.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/di/service_locator.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/notification_service.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/theme/app_sizes.dart';
import 'package:m_kemet/src/core/theme/color_manager.dart';
import 'package:m_kemet/src/core/widgets/layout/app_scaffold.dart';
import 'package:m_kemet/src/features/onboarding/data/datasources/onboarding_local_data_source.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Duration _minSplashDuration = Duration(milliseconds: 800);

  @override
  void initState() {
    super.initState();
    sl<NotificationService>().isSplashActive = true;
    unawaited(_start());
  }

  bool _resolvedIsLoggedIn = false;

  Future<void> _start() async {
    final destination = _resolveDestination();
    try {
      // Run the session checks in parallel with a short branded splash, then
      // continue as soon as both are done instead of a fixed 3s wait.
      await Future.wait<Object?>([
        destination,
        Future<void>.delayed(_minSplashDuration),
      ]);
      if (!mounted) return;
      final resolved = await destination;
      await Go.offAllNamed(resolved.route, arguments: resolved.tabIndex);
    } on Object catch (_) {
      if (!mounted) return;
      await Go.offAllNamed(NamedRoutes.userTypeSelection);
    } finally {
      _finishSplash();
    }
  }

  void _finishSplash() {
    final notifications = sl<NotificationService>()..isSplashActive = false;
    if (_resolvedIsLoggedIn) {
      notifications.consumePendingNotificationRoute();
    } else {
      notifications.clearPendingNotificationRoute();
    }
  }

  Future<({NamedRoutes route, int? tabIndex})> _resolveDestination() async {
    var isLoggedIn = false;
    try {
      isLoggedIn = await SessionManager.isLoggedIn();
      _resolvedIsLoggedIn = isLoggedIn;
      if (isLoggedIn) {
        final userType = await SessionManager.getUserType();
        if (userType == 'employer') {
          return (route: NamedRoutes.companyMain, tabIndex: null);
        }
        return await SessionManager.getJobSeekerRouteDestination();
      }
    } on Object catch (_) {
      _resolvedIsLoggedIn = false;
      return (route: NamedRoutes.userTypeSelection, tabIndex: null);
    }

    var isOnboardingCompleted = false;
    try {
      isOnboardingCompleted = await sl<OnboardingLocalDataSource>()
          .isOnboardingCompleted();
    } on Object catch (_) {}

    return isOnboardingCompleted
        ? (route: NamedRoutes.userTypeSelection, tabIndex: null)
        : (route: NamedRoutes.onboarding, tabIndex: null);
  }

  @override
  Widget build(BuildContext context) => AppScaffold(
    backgroundColor: AppColors.darkNavy,
    body: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.pW24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.pngs.plane
                .image(width: 150, height: 100)
                .animate()
                .slideX(
                  begin: -1.5,
                  end: 0,
                  duration: 1200.ms,
                  curve: Curves.easeOutCubic,
                )
                .fadeIn(duration: 800.ms, curve: Curves.easeIn)
                .scale(
                  begin: const Offset(0.6, 0.6),
                  end: const Offset(1.0, 1.0),
                  duration: 1200.ms,
                  curve: Curves.easeOutBack,
                ),
            Text(
                  S.of(context).splashTitle,
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleLarge?.copyWith(color: AppColors.whiteColor),
                )
                .animate()
                .fadeIn(delay: 600.ms, duration: 900.ms, curve: Curves.easeIn)
                .slideY(
                  begin: 0.4,
                  end: 0,
                  delay: 600.ms,
                  duration: 900.ms,
                  curve: Curves.easeOutCubic,
                ),
          ],
        ),
      ),
    ),
  );
}
