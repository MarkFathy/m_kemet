import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type.dart';
import 'package:m_kemet/features/user_type_selection/domain/usecases/save_user_type_usecase.dart';
import 'package:m_kemet/features/user_type_selection/presentation/bloc/user_type_bloc.dart';
import 'package:m_kemet/features/user_type_selection/presentation/bloc/user_type_event.dart';
import 'package:m_kemet/features/user_type_selection/presentation/bloc/user_type_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockSaveUserType extends Mock implements SaveUserTypeUseCase {}

void main() {
  late _MockSaveUserType saveUseCase;

  setUpAll(() {
    registerFallbackValue(UserType.jobSeeker);
  });

  setUp(() {
    saveUseCase = _MockSaveUserType();
  });

  group('UserTypeBloc', () {
    blocTest<UserTypeBloc, UserTypeState>(
      'does nothing on confirm when no user type is selected',
      build: () => UserTypeBloc(saveUserTypeUseCase: saveUseCase),
      act: (bloc) => bloc.add(const UserTypeConfirmed()),
      expect: () => <UserTypeState>[],
    );

    blocTest<UserTypeBloc, UserTypeState>(
      'updates selectedUserType and emits isSaved=true on confirm',
      build: () {
        when(() => saveUseCase(UserType.employer))
            .thenAnswer((_) async => const Right(null));
        return UserTypeBloc(saveUserTypeUseCase: saveUseCase);
      },
      act: (bloc) async {
        bloc.add(const UserTypeSelected(UserType.employer));
        bloc.add(const UserTypeConfirmed());
      },
      expect: () => [
        const UserTypeState(selectedUserType: UserType.employer),
        const UserTypeState(selectedUserType: UserType.employer, isSaved: true),
      ],
    );
  });
}
