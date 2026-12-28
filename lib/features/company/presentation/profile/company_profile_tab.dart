import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/features/auth/presentation/shared/auth_l10n_mapper.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/features/company/presentation/profile/widgets/company_profile_details_card.dart';
import 'package:m_kemet/features/company/presentation/profile/widgets/company_profile_header_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<AuthBloc, AuthState>(
    buildWhen: (prev, curr) =>
        prev.status != curr.status ||
        prev.user != curr.user ||
        prev.failure != curr.failure,
    builder: (context, authState) {
      final user = authState.user;

      if (authState.status == AuthStatus.loading && user == null) {
        return const AppProgressIndicator.centered();
      }

      if (authState.status == AuthStatus.error && user == null) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.pW24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 16,
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  size: 48,
                  color: context.colors.error,
                ),
                Text(
                  authState.failure?.toLocalizedMessage(context) ??
                      S.of(context).profileLoadError,
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleSmall,
                ),
                ElevatedButton(
                  onPressed: () => context.read<AuthBloc>().getProfile(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.colors.primary,
                    elevation: 0,
                    minimumSize: const Size(160, 44),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    S.of(context).retryAction,
                    style: context.textTheme.titleSmall?.copyWith(
                      color: context.colors.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }

      final companyName =
          (user?.companyName != null && user!.companyName!.isNotEmpty)
          ? user.companyName!
          : (user?.name ?? '');
      final phone = user?.phone ?? '';
      final email = user?.email ?? '';
      final crNumber = user?.crNumber;
      final location = user?.location ?? user?.countryName;
      final isVerified = user?.isVerified ?? (user?.status == 'active');
      final status = user?.status;

      return RefreshIndicator(
        onRefresh: () => context.read<AuthBloc>().getProfile(),
        color: context.colors.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).employerProfileTitle,
                style: context.textTheme.titleLarge,
              ),
              16.szH,
              CompanyProfileHeaderCard(
                companyName: companyName,
                isVerified: isVerified,
                status: status,
              ),
              16.szH,
              CompanyProfileDetailsCard(
                companyName: companyName,
                phone: phone,
                email: email,
                crNumber: crNumber,
                location: location,
              ),
              100.szH,
            ],
          ),
        ),
      );
    },
  );
}
