import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/onboarding/domain/entities/onboarding/onboarding_entity.dart';
import 'package:m_kemet/features/onboarding/domain/usecases/onboarding/complete_onboarding_usecase.dart';
import 'package:m_kemet/features/onboarding/domain/usecases/onboarding/get_onboarding_data_usecase.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/bloc/onboarding_bloc.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/bloc/onboarding_event.dart';
import 'package:m_kemet/features/onboarding/presentation/onboarding/bloc/onboarding_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetPages extends Mock implements GetOnboardingDataUseCase {}

class _MockComplete extends Mock implements CompleteOnboardingUseCase {}

void main() {
  late _MockGetPages getPages;
  late _MockComplete complete;

  const pages = [
    OnboardingEntity(
      title: 'Page 1',
      subTitle: 'Sub 1',
      imagePath: 'assets/pngs/onboarding1.png',
    ),
    OnboardingEntity(
      title: 'Page 2',
      subTitle: 'Sub 2',
      imagePath: 'assets/pngs/onboarding2.png',
    ),
  ];

  setUp(() {
    getPages = _MockGetPages();
    complete = _MockComplete();
  });

  group('OnboardingBloc', () {
    blocTest<OnboardingBloc, OnboardingState>(
      'loads pages, tracks page changes, and marks completed on finish',
      build: () {
        when(() => getPages()).thenAnswer((_) async => const Right(pages));
        when(() => complete()).thenAnswer((_) async => const Right(null));
        return OnboardingBloc(
          getOnboardingDataUseCase: getPages,
          completeOnboardingUseCase: complete,
        );
      },
      act: (bloc) async {
        bloc.add(const OnboardingEvent.loadRequested());
        await Future<void>.delayed(Duration.zero);
        bloc
          ..add(const OnboardingEvent.pageChanged(1))
          ..add(const OnboardingEvent.finished());
      },
      expect: () => [
        const OnboardingState(pages: pages),
        const OnboardingState(pages: pages, currentPage: 1, isLastPage: true),
        const OnboardingState(
          pages: pages,
          currentPage: 1,
          isLastPage: true,
          isCompleted: true,
        ),
      ],
    );
  });
}
