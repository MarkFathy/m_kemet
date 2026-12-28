import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:m_kemet/features/user_type_selection/domain/usecases/user_type/save_user_type_usecase.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/bloc/user_type_event.dart';
import 'package:m_kemet/features/user_type_selection/presentation/selection/bloc/user_type_state.dart';

class UserTypeBloc extends Bloc<UserTypeEvent, UserTypeState> {
  UserTypeBloc({required this.saveUserTypeUseCase})
    : super(const UserTypeState()) {
    on<UserTypeSelected>(_onSelected);
    on<UserTypeConfirmed>(_onConfirmed);
  }

  final SaveUserTypeUseCase saveUserTypeUseCase;

  void _onSelected(UserTypeSelected event, Emitter<UserTypeState> emit) {
    if (isClosed || emit.isDone) return;
    emit(state.copyWith(selectedUserType: event.userType));
  }

  Future<void> _onConfirmed(
    UserTypeConfirmed event,
    Emitter<UserTypeState> emit,
  ) async {
    final selected = state.selectedUserType;
    if (selected == null) return;
    final result = await saveUserTypeUseCase(selected);
    if (isClosed || emit.isDone) return;
    result.fold((_) {}, (_) => emit(state.copyWith(isSaved: true)));
  }
}
