import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/shared/job_seeker_failure.dart';
import 'package:m_kemet/features/job_seeker/domain/repositories/job_seeker_repository.dart';
import 'package:m_kemet/features/job_seeker/domain/usecases/lookups/get_job_seeker_lookups_usecase.dart';
import 'package:mocktail/mocktail.dart';

class _MockJobSeekerRepository extends Mock implements JobSeekerRepository {}

void main() {
  test('delegates getLookups and invalidateCache to repository', () async {
    final repo = _MockJobSeekerRepository();
    const failure = JobSeekerFailure.server(
      statusCode: 500,
      backendMessage: 'Offline',
    );

    when(repo.getLookups).thenAnswer((_) async => const Left(failure));

    final useCase = GetJobSeekerLookupsUseCase(repo);
    final result = await useCase();

    result.fold(
      (l) => expect(l, failure),
      (_) => fail('expected Left'),
    );

    useCase.invalidateCache();
    verify(repo.invalidateLookupsCache).called(1);
  });
}
