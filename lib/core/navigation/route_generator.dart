import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/features/auth/presentation/forgot_password/forgot_password_page.dart';
import 'package:m_kemet/features/auth/presentation/login/login_page.dart';
import 'package:m_kemet/features/auth/presentation/otp_verification/otp_verification_page.dart';
import 'package:m_kemet/features/auth/presentation/register/register_page.dart';
import 'package:m_kemet/features/auth/presentation/terms/terms_and_conditions_page.dart';
import 'package:m_kemet/features/bookmarks/presentation/saved/saved_candidates_page.dart';
import 'package:m_kemet/features/company/presentation/candidate_detail/candidate_detail_page.dart';
import 'package:m_kemet/features/company/presentation/main/company_main_page.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/contact_requests/request_approval_status.dart';
import 'package:m_kemet/features/job_seeker/presentation/company_detail/company_detail_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/contact_requests/my_contact_requests_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/main/job_seeker_main_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/profile/job_seeker_profile_setup_page.dart';
import 'package:m_kemet/features/job_seeker/presentation/request_status/request_status_page.dart';
import 'package:m_kemet/features/notifications/presentation/notifications/notifications_page.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/onboarding_page.dart';
import 'package:m_kemet/features/splash/presentation/splash/splash_page.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/user_type_selection_page.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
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
      NamedRoutes.splash => _buildRoute(const SplashPage(), settings),
      NamedRoutes.onboarding => _buildRoute(const OnboardingPage(), settings),
      NamedRoutes.userTypeSelection => _buildRoute(
        const UserTypeSelectionPage(),
        settings,
      ),
      NamedRoutes.login => _buildRoute(
        LoginPage(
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
        RegisterPage(userType: arguments is UserType ? arguments : null),
        settings,
      ),
      NamedRoutes.forgotPassword => _buildRoute(
        ForgotPasswordPage(
          userType: arguments is UserType ? arguments : null,
        ),
        settings,
      ),
      NamedRoutes.otpVerification => _buildRoute(
        OtpVerificationPage(
          args: arguments is OtpScreenArgs ? arguments : null,
          userType: arguments is UserType
              ? arguments
              : (arguments is OtpScreenArgs ? arguments.userType : null),
        ),
        settings,
      ),
      NamedRoutes.termsAndConditions => _buildRoute(
        const TermsAndConditionsPage(),
        settings,
      ),
      NamedRoutes.jobSeekerProfileSetup => _buildRoute(
        const JobSeekerProfileSetupPage(),
        settings,
      ),
      NamedRoutes.jobSeekerMain => _buildRoute(
        JobSeekerMainPage(initialIndex: arguments is int ? arguments : 0),
        settings,
      ),
      NamedRoutes.requestStatus => _buildRoute(
        RequestStatusPage(
          initialStatus: arguments is RequestApprovalStatus
              ? arguments
              : RequestApprovalStatus.pending,
        ),
        settings,
      ),
      NamedRoutes.companyMain => _buildRoute(
        const CompanyMainPage(),
        settings,
      ),
      NamedRoutes.candidateDetail =>
        arguments is CandidateEntity
            ? _buildRoute(CandidateDetailPage(candidate: arguments), settings)
            : undefineRoute(),
      NamedRoutes.savedCandidates => _buildRoute(
        const SavedCandidatesPage(),
        settings,
      ),
      NamedRoutes.notifications => _buildRoute(
        const NotificationsPage(),
        settings,
      ),
      NamedRoutes.myContactRequests => _buildRoute(
        const MyContactRequestsPage(),
        settings,
      ),
      NamedRoutes.companyDetail =>
        arguments is CompanyListingEntity
            ? _buildRoute(CompanyDetailPage(company: arguments), settings)
            : (arguments is int
                  ? _buildRoute(
                      CompanyDetailPage.byId(companyId: arguments),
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
