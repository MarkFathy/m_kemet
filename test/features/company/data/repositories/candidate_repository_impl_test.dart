import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/request_cancellation.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_local_data_source.dart';
import 'package:m_kemet/features/company/data/datasources/candidate_remote_data_source.dart';
import 'package:m_kemet/features/company/data/models/candidate_detail/contact_request_result_model.dart';
import 'package:m_kemet/features/company/data/models/requests/company_contact_request_model.dart';
import 'package:m_kemet/features/company/data/repositories/candidate_repository_impl.dart';
import 'package:m_kemet/features/company/domain/entities/shared/company_failure.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements CandidateRemoteDataSource {}

class _MockLocal extends Mock implements CandidateLocalDataSource {}

void main() {
  late _MockRemote remote;
  late _MockLocal local;
  late CandidateRepositoryImpl repo;

  setUp(() {
    remote = _MockRemote();
    local = _MockLocal();
    repo = CandidateRepositoryImpl(
      remoteDataSource: remote,
      localDataSource: local,
    );
  });

  group('CandidateRepositoryImpl', () {
    test(
      'getCandidateDetail returns Right on success and NotFoundCompanyFailure on 404',
      () async {
        const candidate = CandidateEntity(
          id: '5',
          name: 'Sami',
          profession: 'Driver',
        );
        when(
          () => remote.getCandidateDetail(
            '5',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => candidate);

        final ok = await repo.getCandidateDetail('5');
        expect(
          ok.getOrElse(
            (_) => const CandidateEntity(id: '', name: '', profession: ''),
          ),
          candidate,
        );

        when(
          () => remote.getCandidateDetail(
            '99',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(const NotFoundException(404, 'Not found', null));
        final err = await repo.getCandidateDetail('99');
        expect(err.isLeft(), isTrue);
        err.fold(
          (f) => expect(f, isA<NotFoundCompanyFailure>()),
          (_) => fail('Expected Left'),
        );
      },
    );

    test('maps unexpected Object errors without leaking raw message', () async {
      when(
        () => remote.getCompanyContactRequests(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('sensitive internal detail'));

      final err = await repo.getCompanyContactRequests();
      err.fold(
        (f) {
          expect(f, isA<ServerCompanyFailure>());
          expect((f as ServerCompanyFailure).backendMessage, isNull);
        },
        (_) => fail('Expected Left'),
      );
    });

    test('returns CancelledCompanyFailure when pre-cancelled', () async {
      final cancellation = RequestCancellation()..cancel();
      final res = await repo.getCompanyContactRequests(
        cancellation: cancellation,
      );
      res.fold(
        (f) => expect(f, isA<CancelledCompanyFailure>()),
        (_) => fail('Expected Left'),
      );
      verifyNever(
        () => remote.getCompanyContactRequests(
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('maps DioException timeout to NetworkCompanyFailure', () async {
      when(
        () => remote.getCandidateDetail(
          '5',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/api/job-seekers/5'),
          type: DioExceptionType.connectionTimeout,
        ),
      );

      final res = await repo.getCandidateDetail('5');
      res.fold(
        (f) => expect(f, isA<NetworkCompanyFailure>()),
        (_) => fail('Expected Left'),
      );
    });

    test('sendContactRequest and getCompanyContactRequests map models to entities', () async {
      when(
        () => remote.sendContactRequest(
          '5',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const ContactRequestResultModel(
          message: 'Sent',
          statusLabel: 'Pending',
        ),
      );
      when(
        () => remote.getCompanyContactRequests(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const [
          CompanyContactRequestModel(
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

      sendRes.fold(
        (_) => fail('Expected Right'),
        (entity) {
          expect(entity.message, 'Sent');
          expect(entity.statusLabel, 'Pending');
        },
      );
      expect(listRes.getOrElse((_) => []), hasLength(1));
    });

    test('delegates local cache methods to CandidateLocalDataSource', () async {
      when(() => local.isCandidateContactRequested('5')).thenReturn(true);
      when(() => local.getCachedContactStatus('5')).thenReturn('Pending');
      when(
        () => local.cacheCandidateContactRequest('5', 'Pending'),
      ).thenAnswer((_) async {});
      when(
        () => local.clearCandidateContactRequestCache('5'),
      ).thenAnswer((_) async {});

      expect(repo.isCandidateContactRequested('5'), isTrue);
      expect(repo.getCachedContactStatus('5'), 'Pending');
      await repo.cacheCandidateContactRequest('5', 'Pending');
      await repo.clearCandidateContactRequestCache('5');

      verify(() => local.cacheCandidateContactRequest('5', 'Pending'))
          .called(1);
      verify(() => local.clearCandidateContactRequestCache('5')).called(1);
    });
  });
}
