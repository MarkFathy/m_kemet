import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:m_kemet/src/features/auth/presentation/bloc/auth_state.dart';
import 'package:material_ui/material_ui.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<AuthBloc>(
    create: (context) {
      final bloc = sl<AuthBloc>();
      unawaited(bloc.fetchTerms());
      return bloc;
    },
    child: const _TermsAndConditionsView(),
  );
}

class _TermsAndConditionsView extends StatelessWidget {
  const _TermsAndConditionsView();

  @override
  Widget build(BuildContext context) => AppScaffold(
    safeTop: true,
    backgroundColor: AppColors.pageBg,
    body: Padding(
      padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Bar
          Row(
            children: [
              const CustomBackButton(),
              12.szW,
              Expanded(
                child: Text(
                  S.of(context).termsScreenTitle,
                  style: getTextStyle().darkNavy.w700.s20,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          16.szH,

          // Last updated pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.softBlueBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.update_rounded,
                  size: 14,
                  color: AppColors.darkNavy,
                ),
                6.szW,
                Text(
                  S.of(context).termsLastUpdated,
                  style: getTextStyle().darkNavy.w600.s12,
                ),
              ],
            ),
          ),

          16.szH,

          // Dynamic API Content
          Expanded(
            child: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                if (state.termsLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.darkNavy),
                  );
                }

                if (state.errorMessage != null && state.terms.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          size: 48,
                          color: AppColors.errorRed,
                        ),
                        12.szH,
                        Text(
                          state.errorMessage!,
                          style: getTextStyle().darkNavy.w600.s14,
                          textAlign: TextAlign.center,
                        ),
                        16.szH,
                        CustomButton(
                          text: S.of(context).retryAction,
                          onPressed: () =>
                              context.read<AuthBloc>().fetchTerms(),
                        ),
                      ],
                    ),
                  );
                }

                final activeTerms =
                    state.terms.where((t) => t.isActive).toList()
                      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

                if (activeTerms.isEmpty) {
                  return Center(
                    child: Text(
                      S.of(context).noRequestsTitle,
                      style: getTextStyle().greyColor.w500.s14,
                    ),
                  );
                }

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: activeTerms.length,
                        separatorBuilder: (context, index) => const Divider(
                          color: AppColors.dividerGrey,
                          height: 32,
                        ),
                        itemBuilder: (context, index) {
                          final term = activeTerms[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                term.title,
                                style: getTextStyle().darkNavy.w700.s16,
                              ),
                              8.szH,
                              Text(
                                term.desc,
                                style: getTextStyle().greyColor.w400.s16
                                    .copyWith(height: 1.6),
                              ),
                            ],
                          );
                        },
                      ),
                      20.szH,
                    ],
                  ),
                );
              },
            ),
          ),

          12.szH,

          // Accept & Continue Action Button
          CustomButton(
            text: S.of(context).acceptAndContinue,
            onPressed: () {
              Navigator.pop(context, true);
            },
          ),

          8.szH,
        ],
      ),
    ),
  );
}
