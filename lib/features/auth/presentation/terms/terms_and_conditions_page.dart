import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/widgets/buttons/custom_back_button.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/features/auth/presentation/shared/auth_l10n_mapper.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_bloc.dart';
import 'package:m_kemet/features/auth/presentation/shared/bloc/auth_state.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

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
  Widget build(BuildContext context) {
    final s = S.of(context);
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
    );

    return Scaffold(
      backgroundColor: context.colors.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: AppPadding.pH12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 12,
                children: [
                  const CustomBackButton(),
                  Expanded(
                    child: Text(
                      s.termsScreenTitle,
                      style: context.textTheme.titleLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              16.szH,

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: context.colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    Icon(
                      Icons.update_rounded,
                      size: 14,
                      color: context.colors.primary,
                    ),
                    Text(
                      s.termsLastUpdated,
                      style: context.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),

              16.szH,

              Expanded(
                child: BlocBuilder<AuthBloc, AuthState>(
                  buildWhen: (prev, curr) =>
                      prev.termsLoading != curr.termsLoading ||
                      prev.terms != curr.terms ||
                      prev.failure != curr.failure,
                  builder: (context, state) {
                    if (state.termsLoading) {
                      return const AppProgressIndicator.centered();
                    }

                    if (state.failure != null && state.terms.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.error_outline_rounded,
                              size: 48,
                              color: context.colors.error,
                            ),
                            12.szH,
                            Text(
                              state.failure!.toLocalizedMessage(context),
                              style: context.textTheme.titleSmall,
                              textAlign: TextAlign.center,
                            ),
                            16.szH,
                            CustomButton(
                              text: s.retryAction,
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
                          s.noRequestsTitle,
                          style: context.textTheme.titleSmall?.copyWith(
                            color: context.colors.onSurfaceVariant,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }

                    return CustomScrollView(
                      physics: const BouncingScrollPhysics(),
                      slivers: [
                        SliverList.separated(
                          itemCount: activeTerms.length,
                          separatorBuilder: (context, index) => Divider(
                            color: context.colors.outlineVariant,
                            height: 32,
                          ),
                          itemBuilder: (context, index) {
                            final term = activeTerms[index];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 8,
                              children: [
                                Text(
                                  term.title,
                                  style: context.textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  term.desc,
                                  style: context.textTheme.bodyLarge?.copyWith(
                                    color: context.colors.onSurfaceVariant,
                                    height: 1.6,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 20)),
                      ],
                    );
                  },
                ),
              ),

              12.szH,

              CustomButton(
                text: s.acceptAndContinue,
                onPressed: () {
                  Navigator.pop(context, true);
                },
              ),

              8.szH,
            ],
          ),
        ),
      ),
    );
  }
}
