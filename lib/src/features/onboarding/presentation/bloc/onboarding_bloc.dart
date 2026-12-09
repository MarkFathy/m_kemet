import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/src/features/onboarding/domain/usecases/complete_onboarding_usecase.dart';
import 'package:m_kemet/src/features/onboarding/domain/usecases/get_onboarding_data_usecase.dart';
import 'package:m_kemet/src/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:m_kemet/src/features/onboarding/presentation/bloc/onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc({
    required this.getOnboardingDataUseCase,
    required this.completeOnboardingUseCase,
  }) : super(const OnboardingState()) {
    on<OnboardingLoadRequested>(_onLoadRequested);
    on<OnboardingPageChanged>(_onPageChanged);
    on<OnboardingFinished>(_onFinished);
  }

  final GetOnboardingDataUseCase getOnboardingDataUseCase;
  final CompleteOnboardingUseCase completeOnboardingUseCase;

  Future<void> _onLoadRequested(
    OnboardingLoadRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    final result = await getOnboardingDataUseCase();
    if (isClosed) return;
    result.fold(
      (failure) {},
      (pages) =>
          emit(state.copyWith(pages: pages, isLastPage: pages.length <= 1)),
    );
  }

  void _onPageChanged(
    OnboardingPageChanged event,
    Emitter<OnboardingState> emit,
  ) {
    if (isClosed) return;
    final isLast = event.index == state.pages.length - 1;
    emit(state.copyWith(currentPage: event.index, isLastPage: isLast));
  }

  Future<void> _onFinished(
    OnboardingFinished event,
    Emitter<OnboardingState> emit,
  ) async {
    await completeOnboardingUseCase();
    if (isClosed) return;
    emit(state.copyWith(isCompleted: true));
  }
}
