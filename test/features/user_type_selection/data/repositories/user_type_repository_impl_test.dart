import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/user_type_selection/data/datasources/user_type_local_data_source.dart';
import 'package:m_kemet/features/user_type_selection/data/repositories/user_type_repository_impl.dart';
import 'package:m_kemet/features/user_type_selection/domain/entities/user_type/user_type.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocal extends Mock implements UserTypeLocalDataSource {}

void main() {
  late _MockLocal local;
  late UserTypeRepositoryImpl repo;

  setUpAll(() {
    registerFallbackValue(UserType.jobSeeker);
  });

  setUp(() {
    local = _MockLocal();
    repo = UserTypeRepositoryImpl(local);
  });

  group('UserTypeRepositoryImpl', () {
    test(
      'saveSelectedUserType and getSelectedUserType delegate and map errors',
      () async {
        when(() => local.saveUserType(UserType.employer))
            .thenAnswer((_) async {});
        when(() => local.getUserType())
            .thenAnswer((_) async => UserType.employer);

        expect(
          (await repo.saveSelectedUserType(UserType.employer)).isRight(),
          isTrue,
        );
        expect(
          (await repo.getSelectedUserType()).getOrElse((_) => null),
          UserType.employer,
        );

        when(() => local.getUserType()).thenThrow(Exception('storage fail'));
        expect((await repo.getSelectedUserType()).isLeft(), isTrue);
      },
    );
  });
}
