import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/error/failure.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_remote_data_source.dart';
import 'package:m_kemet/features/company/data/models/company_contact_request_model.dart';
import 'package:m_kemet/features/company/data/repositories/candidate_repository_impl.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements CandidateRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late CandidateRepositoryImpl repo;

  setUp(() {
    remote = _MockRemote();
    repo = CandidateRepositoryImpl(remoteDataSource: remote);
  });

  group('CandidateRepositoryImpl', () {
    test('getCandidateDetail returns Right on success and Left on ServerException', () async {
      const candidate = CandidateEntity(
        id: '5',
        name: 'Sami',
        profession: 'Driver',
      );
      when(() => remote.getCandidateDetail('5'))
          .thenAnswer((_) async => candidate);

      final ok = await repo.getCandidateDetail('5');
      expect(
        ok.getOrElse((_) => const CandidateEntity(id: '', name: '', profession: '')),
        candidate,
      );

      when(() => remote.getCandidateDetail('99'))
          .thenThrow(const NotFoundException(404, 'Not found', null));
      final err = await repo.getCandidateDetail('99');
      expect(err.isLeft(), isTrue);
      err.fold((f) => expect(f, isA<ServerFailure>()), (_) => fail('Left'));
    });

    test('sendContactRequest and getCompanyContactRequests return Right', () async {
      when(() => remote.sendContactRequest('5'))
          .thenAnswer((_) async => {'status': 'sent'});
      when(() => remote.getCompanyContactRequests()).thenAnswer(
        (_) async => [
          const CompanyContactRequestModel(
            id: 1,
            name: 'Sami',
            profession: 'Driver',
            status: 'pending',
            statusLabel: 'Pending',
          ),
        ],
      );

      final sendRes = await repo.sendContactRequest('5');
      final listRes = await repo.getCompanyContactRequests();

      expect(sendRes.isRight(), isTrue);
      expect(listRes.getOrElse((_) => []), hasLength(1));
    });
  });
}
