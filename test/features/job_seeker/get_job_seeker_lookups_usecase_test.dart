import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/error/failure.dart';
import 'package:m_kemet/src/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/src/features/job_seeker/domain/usecases/get_job_seeker_lookups_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockJobSeekerRepository extends Mock implements JobSeekerRepository {}

void main() {
  test(
    'returns Left(Failure) when required lookups fail instead of Right with empty lists',
    () async {
      final repo = _MockJobSeekerRepository();
      const failure = ServerFailure(ServerException(500, 'Offline', null));

      when(repo.getProfessions).thenAnswer((_) async => const Left(failure));
      when(repo.getExperienceLevels)
          .thenAnswer((_) async => const Left(failure));
      when(repo.getQualifications).thenAnswer((_) async => const Left(failure));
      when(repo.getCountries).thenAnswer((_) async => const Left(failure));
      when(repo.getGenders).thenAnswer((_) async => const Left(failure));

      final useCase = GetJobSeekerLookupsUseCase(repo);
      final result = await useCase();

      expect(result.isLeft(), isTrue);
      result.fold(
        (l) => expect(l.serverException.message, 'Offline'),
        (_) => fail('expected Left'),
      );
    },
  );
}
