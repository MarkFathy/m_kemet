import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/buttons/language_switcher_button.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/bloc/user_type_bloc.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/bloc/user_type_event.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/bloc/user_type_state.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/widgets/user_type_option_card.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class UserTypeSelectionPage extends StatelessWidget {
  const UserTypeSelectionPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<UserTypeBloc>(
    create: (_) => sl<UserTypeBloc>(),
    child: const _UserTypeSelectionView(),
  );
}

class _UserTypeSelectionView extends StatelessWidget {
  const _UserTypeSelectionView();

  void _navigateToAuth(UserType? selectedType) {
    unawaited(Go.offAllNamed(NamedRoutes.login, arguments: selectedType));
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
      maxWidth: Responsive.formMaxWidth,
    );

    return BlocListener<UserTypeBloc, UserTypeState>(
      listenWhen: (prev, curr) => prev.isSaved != curr.isSaved,
      listener: (context, state) {
        if (state.isSaved) {
          _navigateToAuth(state.selectedUserType);
        }
      },
      child: Scaffold(
        backgroundColor: context.colors.surface,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
                child: Column(
                  children: [
                    const Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: LanguageSwitcherButton(),
                    ),
                    40.szH,
                    Text(
                      S.of(context).userTypeSubtitle,
                      textAlign: TextAlign.start,
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.colors.secondary,
                        height: 1.5,
                      ),
                    ),
                    16.szH,
                    BlocSelector<UserTypeBloc, UserTypeState, UserType?>(
                      selector: (state) => state.selectedUserType,
                      builder: (context, selectedType) {
                        final bloc = context.read<UserTypeBloc>();
                        return Column(
                          children: [
                            UserTypeOptionCard(
                              isSelected: selectedType == UserType.jobSeeker,
                              onTap: () => bloc.add(
                                const UserTypeEvent.selected(
                                  UserType.jobSeeker,
                                ),
                              ),
                              iconWidget: Icon(
                                Icons.person_search_rounded,
                                size: 24,
                                color: context.colors.primary,
                              ),
                              title: S.of(context).jobSeekerTitle,
                              description: S.of(context).jobSeekerDesc,
                              features: [
                                S.of(context).jobSeekerFeature1,
                                S.of(context).jobSeekerFeature2,
                              ],
                            ),
                            12.szH,
                            UserTypeOptionCard(
                              isSelected: selectedType == UserType.employer,
                              onTap: () => bloc.add(
                                const UserTypeEvent.selected(UserType.employer),
                              ),
                              iconWidget: Icon(
                                Icons.business_rounded,
                                size: 24,
                                color: context.colors.primary,
                              ),
                              title: S.of(context).employerTitle,
                              description: S.of(context).employerDesc,
                              features: [
                                S.of(context).employerFeature1,
                                S.of(context).employerFeature2,
                              ],
                            ),
                            20.szH,
                            CustomButton(
                              text: S.of(context).continueAction,
                              onPressed: selectedType == null
                                  ? null
                                  : () => bloc.add(
                                      const UserTypeEvent.confirmed(),
                                    ),
                            ),
                          ],
                        );
                      },
                    ),
                    12.szH,
                  ],
                ),
            ),
          ),
        ),
      ),
    );
  }
}
