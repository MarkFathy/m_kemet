import 'package:dio/dio.dart';
import 'package:m_kemet/core/error/exceptions.dart';
import 'package:m_kemet/core/network/api_endpoints.dart';
import 'package:m_kemet/core/network/dio_client.dart';
import 'package:m_kemet/features/company/data/models/candidate_detail/contact_request_result_model.dart';
import 'package:m_kemet/features/company/data/models/requests/company_contact_request_model.dart';
import 'package:m_kemet/shared/data/models/candidate_model.dart';
import 'package:m_kemet/shared/domain/entities/candidate_entity.dart';

abstract interface class CandidateRemoteDataSource {
  Future<CandidateEntity> getCandidateDetail(
    String candidateId, {
    CancelToken? cancelToken,
  });

  Future<ContactRequestResultModel> sendContactRequest(
    String candidateId, {
    CancelToken? cancelToken,
  });

  Future<List<CompanyContactRequestModel>> getCompanyContactRequests({
    CancelToken? cancelToken,
  });
}

final class CandidateRemoteDataSourceImpl implements CandidateRemoteDataSource {
  final DioClient _dioClient;

  CandidateRemoteDataSourceImpl(this._dioClient);

  @override
  Future<CandidateEntity> getCandidateDetail(
    String candidateId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.dio.get<dynamic>(
      '${ApiEndpoints.jobSeekers}/$candidateId',
      cancelToken: cancelToken,
    );
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final data = body['data'];
      if (data is Map<String, dynamic>) {
        final candidateJson = data['candidate'] is Map<String, dynamic>
            ? Map<String, dynamic>.from(data['candidate'] as Map)
            : Map<String, dynamic>.from(data);

        // Merge root-level contact request information if present
        for (final key in const [
          'contact_request',
          'has_contact_request',
          'is_contact_requested',
          'already_sent',
          'application',
          'can_contact',
          'can_send_contact_request',
          'status',
          'status_label',
          'contact_request_status',
        ]) {
          if (data.containsKey(key) && !candidateJson.containsKey(key)) {
            candidateJson[key] = data[key];
          }
        }
        return CandidateModel.fromJson(candidateJson);
      }
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<ContactRequestResultModel> sendContactRequest(
    String candidateId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.jobSeekerContactRequest(candidateId),
      cancelToken: cancelToken,
    );
    if (response.data is Map<String, dynamic>) {
      return ContactRequestResultModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<List<CompanyContactRequestModel>> getCompanyContactRequests({
    CancelToken? cancelToken,
  }) async {
    final response = await _dioClient.dio.get<dynamic>(
      ApiEndpoints.myRequests,
      cancelToken: cancelToken,
    );
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final rawData = body['data'];
      if (rawData is List) {
        return rawData
            .whereType<Map<String, dynamic>>()
            .map(CompanyContactRequestModel.fromJson)
            .toList();
      }
    }
    return [];
  }
}
