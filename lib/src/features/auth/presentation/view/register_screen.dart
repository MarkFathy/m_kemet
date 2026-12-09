import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/responsive/responsive.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/services/session_manager.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/custom_snack_bar.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_state.dart';
import 'package:m_kemet/src/features/user_type_selection/domain/entities/user_type.dart';
import 'package:material_ui/material_ui.dart';

class RegisterScreen extends StatelessWidget {
  final UserType? userType;

  const RegisterScreen({super.key, this.userType});

  @override
  Widget build(BuildContext context) {
    final selectedType = userType ?? UserType.jobSeeker;

    return BlocProvider<AuthBloc>(
      create: (context) {
        final bloc = sl<AuthBloc>()..setUserType(selectedType);
        unawaited(bloc.fetchGenders());
        unawaited(bloc.fetchCountries());
        return bloc;
      },
      child: _RegisterView(userType: selectedType),
    );
  }
}

class _RegisterView extends StatelessWidget {
  final UserType userType;

  const _RegisterView({required this.userType});

  @override
  Widget build(BuildContext context) {
    final isEmployer = userType == UserType.employer;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.error && state.errorMessage != null) {
          CustomSnackBar.showError(context, message: state.errorMessage!);
        } else if (state.status == AuthStatus.registerSuccess ||
            state.status == AuthStatus.loginSuccess ||
            state.status == AuthStatus.authenticated) {
          CustomSnackBar.showSuccess(
            context,
            message:
                state.successMessage ??
                S.of(context).registrationSuccessMessage,
          );
          if (isEmployer) {
            unawaited(Go.offAllNamed(NamedRoutes.companyMain));
          } else {
            unawaited(SessionManager.setJobSeekerProfileCompleted(false));
            unawaited(Go.offAllNamed(NamedRoutes.jobSeekerProfileSetup));
          }
        }
      },
      builder: (context, state) => const AppScaffold(
        safeTop: true,
        maxContentWidth: Responsive.formMaxWidth,
        backgroundColor: AppColors.pageBg,
        body: SizedBox.shrink(),
      ),
    );
  }
}
