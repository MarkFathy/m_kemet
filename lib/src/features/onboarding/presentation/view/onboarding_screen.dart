import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/app_sizes.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/src/core/navigation/named_routes.dart';
import 'package:m_kemet/src/core/navigation/navigator.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:m_kemet/src/core/widgets/app_progress_indicator.dart';
import 'package:m_kemet/src/core/widgets/app_scaffold.dart';
import 'package:m_kemet/src/core/widgets/buttons/custom_button.dart';
import 'package:m_kemet/src/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:m_kemet/src/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:m_kemet/src/features/onboarding/presentation/bloc/onboarding_state.dart';
import 'package:m_kemet/src/features/onboarding/presentation/widgets/onboarding_dots_indicator.dart';
import 'package:m_kemet/src/features/onboarding/presentation/widgets/onboarding_page_item.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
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
  Widget build(BuildContext context) => BlocProvider<OnboardingBloc>(
    create: (context) =>
        sl<OnboardingBloc>()..add(const OnboardingLoadRequested()),
    child: BlocConsumer<OnboardingBloc, OnboardingState>(
      listener: (context, state) {
        if (state.isCompleted) {
          _navigateToNextScreen();
        }
      },
      builder: (context, state) {
        final cubit = context.read<OnboardingBloc>();

        if (state.pages.isEmpty) {
          return const AppScaffold(
            safeTop: true,
            body: AppProgressIndicator.centered(),
          );
        }

        return AppScaffold(
          safeTop: true,
          backgroundColor: AppColors.pageBg,
          body: Column(
            children: [
              // Top Bar with "Skip" button on Page 1 & Page 2
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppPadding.pH12),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (!state.isLastPage)
                        TextButton(
                          onPressed: () {
                            cubit.add(const OnboardingFinished());
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.darkNavy,
                          ),
                          child: Text(
                            S.of(context).skip,
                            style: getTextStyle().darkNavy.w600.s16,
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // PageView Body
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: state.pages.length,
                  onPageChanged: (index) =>
                      cubit.add(OnboardingPageChanged(index)),
                  itemBuilder: (context, index) =>
                      OnboardingPageItem(item: state.pages[index]),
                ),
              ),

              // Bottom Section: Dots Indicator & Action Button
              Padding(
                padding: const EdgeInsets.only(
                  bottom: AppPadding.pH32,
                  top: AppPadding.pH16,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Dots Indicator
                    OnboardingDotsIndicator(
                      controller: _pageController,
                      count: state.pages.length,
                    ),

                    32.szH,

                    // Action Button ("Next" or "Get Started")
                    if (state.isLastPage)
                      CustomButton(
                        text: S.of(context).getStarted,
                        onPressed: () {
                          cubit.add(const OnboardingFinished());
                        },
                      )
                    else
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          48.szW,
                          InkWell(
                            onTap: () {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.easeInOut,
                              );
                            },
                            customBorder: const CircleBorder(),
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: const BoxDecoration(
                                color: AppColors.darkNavy,
                                shape: BoxShape.circle,
                              ),
                              child: Transform.flip(
                                flipX:
                                    Directionality.of(context) ==
                                    TextDirection.rtl,
                                child: const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
