import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/features/auth/presentation/view/forgot_password_screen.dart';
import 'package:m_kemet/src/features/auth/presentation/view/login_screen.dart';
import 'package:m_kemet/src/features/auth/presentation/view/otp_verification_screen.dart';
import 'package:m_kemet/src/features/auth/presentation/view/register_screen.dart';
import 'package:m_kemet/src/features/auth/presentation/view/terms_and_conditions_screen.dart';
import 'package:m_kemet/src/features/bookmarks/presentation/view/saved_candidates_screen.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/presentation/view/candidate_detail_screen.dart';
import 'package:m_kemet/src/features/company/presentation/view/company_main_screen.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/company_listing_entity.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/view/company_detail_screen.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/view/job_seeker_main_screen.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/view/job_seeker_profile_setup_screen.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/view/my_contact_requests_screen.dart';
import 'package:m_kemet/src/features/job_seeker/presentation/view/request_status_screen.dart';
import 'package:m_kemet/src/features/notifications/presentation/view/notifications_screen.dart';
import 'package:m_kemet/src/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:m_kemet/src/features/splash/presentation/splash_screen.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';
import 'package:m_kemet/src/features/user_type_selection/presentation/view/user_type_selection_screen.dart';
import 'package:material_ui/material_ui.dart';

class RouterGenerator {
  RouterGenerator._();

  static const Duration _transitionDuration = Duration(milliseconds: 320);
  static const Duration _reverseTransitionDuration = Duration(
    milliseconds: 260,
  );
  static const Curve _transitionCurve = Curves.easeOutCubic;

  static Route<dynamic> _buildRoute(Widget page, RouteSettings settings) =>
      PageRouteBuilder<dynamic>(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        settings: settings,
        transitionDuration: _transitionDuration,
        reverseTransitionDuration: _reverseTransitionDuration,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Unified RTL-aware transition: fade + subtle directional slide
          // with a gentle parallax exit for the page beneath.
          final isRtl = Directionality.of(context) == TextDirection.rtl;
          final enterOffset = Offset(isRtl ? -0.06 : 0.06, 0);
          final exitOffset = Offset(isRtl ? 0.04 : -0.04, 0);
          final curve = CurveTween(curve: _transitionCurve);

          return SlideTransition(
            position: Tween<Offset>(
              begin: Offset.zero,
              end: exitOffset,
            ).chain(curve).animate(secondaryAnimation),
            child: FadeTransition(
              opacity: Tween<double>(
                begin: 1.0,
                end: 0.92,
              ).chain(curve).animate(secondaryAnimation),
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: enterOffset,
                  end: Offset.zero,
                ).chain(curve).animate(animation),
                child: FadeTransition(
                  opacity: Tween<double>(
                    begin: 0.0,
                    end: 1.0,
                  ).chain(curve).animate(animation),
                  child: child,
                ),
              ),
            ),
          );
        },
      );

  static Route<dynamic> getRoute(RouteSettings settings) {
    final arguments = settings.arguments;

    final namedRoute = NamedRoutes.values.cast<NamedRoutes?>().firstWhere(
      (e) => e?.routeName == settings.name,
      orElse: () => null,
    );

    if (namedRoute == null) return undefineRoute();

    return switch (namedRoute) {
      NamedRoutes.splash => _buildRoute(const SplashScreen(), settings),
      NamedRoutes.onboarding => _buildRoute(const OnboardingScreen(), settings),
      NamedRoutes.userTypeSelection => _buildRoute(
        const UserTypeSelectionScreen(),
        settings,
      ),
      NamedRoutes.login => _buildRoute(
        LoginScreen(
          userType: arguments is LoginScreenArgs
              ? arguments.userType
              : (arguments is UserType ? arguments : null),
          initialEmail: arguments is LoginScreenArgs
              ? arguments.initialEmail
              : null,
        ),
        settings,
      ),
      NamedRoutes.register => _buildRoute(
        RegisterScreen(userType: arguments is UserType ? arguments : null),
        settings,
      ),
      NamedRoutes.forgotPassword => _buildRoute(
        ForgotPasswordScreen(
          userType: arguments is UserType ? arguments : null,
        ),
        settings,
      ),
      NamedRoutes.otpVerification => _buildRoute(
        OtpVerificationScreen(
          args: arguments is OtpScreenArgs ? arguments : null,
          userType: arguments is UserType
              ? arguments
              : (arguments is OtpScreenArgs ? arguments.userType : null),
        ),
        settings,
      ),
      NamedRoutes.termsAndConditions => _buildRoute(
        const TermsAndConditionsScreen(),
        settings,
      ),
      NamedRoutes.jobSeekerProfileSetup => _buildRoute(
        const JobSeekerProfileSetupScreen(),
        settings,
      ),
      NamedRoutes.jobSeekerMain => _buildRoute(
        JobSeekerMainScreen(initialIndex: arguments is int ? arguments : 0),
        settings,
      ),
      NamedRoutes.requestStatus => _buildRoute(
        RequestStatusScreen(
          initialStatus: arguments is RequestApprovalStatus
              ? arguments
              : RequestApprovalStatus.pending,
        ),
        settings,
      ),
      NamedRoutes.companyMain => _buildRoute(
        const CompanyMainScreen(),
        settings,
      ),
      NamedRoutes.candidateDetail =>
        arguments is CandidateEntity
            ? _buildRoute(CandidateDetailScreen(candidate: arguments), settings)
            : undefineRoute(),
      NamedRoutes.savedCandidates => _buildRoute(
        const SavedCandidatesScreen(),
        settings,
      ),
      NamedRoutes.notifications => _buildRoute(
        const NotificationsScreen(),
        settings,
      ),
      NamedRoutes.myContactRequests => _buildRoute(
        const MyContactRequestsScreen(),
        settings,
      ),
      NamedRoutes.companyDetail =>
        arguments is CompanyListingEntity
            ? _buildRoute(CompanyDetailScreen(company: arguments), settings)
            : (arguments is int
                  ? _buildRoute(
                      CompanyDetailScreen.byId(companyId: arguments),
                      settings,
                    )
                  : undefineRoute()),
    };
  }

  static Route<dynamic> undefineRoute() => MaterialPageRoute(
    builder: (_) =>
        const Scaffold(body: Center(child: Text('No route defined'))),
  );
}
