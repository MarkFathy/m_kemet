import 'dart:async';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/core/di/service_locator.dart';
import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/navigation/navigator.dart';
import 'package:m_kemet/core/theme/app_sizes.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:m_kemet/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/core/widgets/feedback/app_progress_indicator.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/bloc/onboarding_bloc.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/bloc/onboarding_event.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/bloc/onboarding_state.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/widgets/onboarding_dots_indicator.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/widgets/onboarding_page_item.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<OnboardingBloc>(
    create: (_) =>
        sl<OnboardingBloc>()..add(const OnboardingEvent.loadRequested()),
    child: const _OnboardingView(),
  );
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToNextScreen() {
    unawaited(Go.offAllNamed(NamedRoutes.userTypeSelection));
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = Responsive.contentHorizontalPadding(
      MediaQuery.sizeOf(context).width,
    );

    return BlocConsumer<OnboardingBloc, OnboardingState>(
      listenWhen: (prev, curr) => prev.isCompleted != curr.isCompleted,
      listener: (context, state) {
        if (state.isCompleted) {
          _navigateToNextScreen();
        }
      },
      buildWhen: (prev, curr) => !listEquals(prev.pages, curr.pages),
      builder: (context, state) {
        if (state.pages.isEmpty) {
          return Scaffold(
            backgroundColor: context.colors.surface,
            body: const SafeArea(child: AppProgressIndicator.centered()),
          );
        }

        final bloc = context.read<OnboardingBloc>();

        return Scaffold(
          backgroundColor: context.colors.surface,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppPadding.pH12,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 40),
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: BlocSelector<OnboardingBloc, OnboardingState, bool>(
                          selector: (s) => s.isLastPage,
                          builder: (context, isLastPage) => isLastPage
                              ? const SizedBox.shrink()
                              : TextButton(
                                  onPressed: () =>
                                      bloc.add(const OnboardingEvent.finished()),
                                  style: TextButton.styleFrom(
                                    foregroundColor: context.colors.primary,
                                  ),
                                  child: Text(
                                    S.of(context).skip,
                                    style: context.textTheme.titleMedium,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: state.pages.length,
                      onPageChanged: (index) =>
                          bloc.add(OnboardingEvent.pageChanged(index)),
                      itemBuilder: (context, index) =>
                          OnboardingPageItem(item: state.pages[index]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppPadding.pH32,
                      top: AppPadding.pH16,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 32,
                      children: [
                        OnboardingDotsIndicator(
                          controller: _pageController,
                          count: state.pages.length,
                        ),
                        BlocSelector<OnboardingBloc, OnboardingState, bool>(
                          selector: (s) => s.isLastPage,
                          builder: (context, isLastPage) => isLastPage
                              ? CustomButton(
                                  text: S.of(context).getStarted,
                                  onPressed: () =>
                                      bloc.add(const OnboardingEvent.finished()),
                                )
                              : Align(
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: Material(
                                    color: context.colors.primary,
                                    shape: const CircleBorder(),
                                    clipBehavior: Clip.antiAlias,
                                    child: InkWell(
                                      onTap: () {
                                        unawaited(
                                          _pageController.nextPage(
                                            duration: const Duration(
                                              milliseconds: 400,
                                            ),
                                            curve: Curves.easeInOut,
                                          ),
                                        );
                                      },
                                      child: SizedBox(
                                        width: 56,
                                        height: 56,
                                        child: Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          color: context.colors.onPrimary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
