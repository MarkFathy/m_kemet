import 'package:m_kemet/src/core/error/exceptions.dart';
import 'package:m_kemet/src/core/network/api_endpoints.dart';
import 'package:m_kemet/src/core/network/dio_client.dart';
import 'package:m_kemet/src/features/company/data/models/candidate_model.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';

abstract class BookmarksRemoteDataSource {
  Future<List<CandidateEntity>> getBookmarks();
  Future<CandidateEntity> toggleBookmark(String candidateId);
}

class BookmarksRemoteDataSourceImpl implements BookmarksRemoteDataSource {
  final DioClient _dioClient;

  BookmarksRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<CandidateEntity>> getBookmarks() async {
    final response = await _dioClient.dio.get<dynamic>(ApiEndpoints.bookmarks);
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final rawData = body['data'];
      if (rawData is List) {
        final models = rawData.map((item) {
          final map = Map<String, dynamic>.from(item as Map);
          map['is_bookmarked'] = true;
          return CandidateModel.fromJson(map);
        }).toList();

        // Bound detail enrichment concurrency so large bookmark lists do not
        // fire an unbounded N+1 HTTP storm.
        const batchSize = 4;
        final enriched = <CandidateEntity>[];
        for (var i = 0; i < models.length; i += batchSize) {
          final end = (i + batchSize < models.length)
              ? i + batchSize
              : models.length;
          final chunk = models.sublist(i, end);
          enriched.addAll(
            await Future.wait(
              chunk.map((model) async {
                if (model.experienceYears.isEmpty) {
                  try {
                    final detail = await _fetchCandidateDetail(model.id);
                    if (detail.experienceYears.isNotEmpty) {
                      return model.copyWith(
                        experienceYears: detail.experienceYears,
                        bio: detail.bio.isNotEmpty ? detail.bio : model.bio,
                        isSaved: true,
                      );
                    }
                  } on Object catch (_) {}
                }
                return model.copyWith(isSaved: true);
              }),
            ),
          );
        }
        return enriched;
      }
    }
    throw const ServerException(500, 'Invalid response from server', null);
  }

  @override
  Future<CandidateEntity> toggleBookmark(String candidateId) async {
    final response = await _dioClient.dio.post<dynamic>(
      ApiEndpoints.jobSeekerBookmark(candidateId),
    );

    var isBookmarked = false;
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final data = body['data'];
      if (data is Map<String, dynamic> && data['is_bookmarked'] is bool) {
        isBookmarked = data['is_bookmarked'] as bool;
      } else if (body['message']?.toString().toLowerCase().contains('added') ??
          false) {
        isBookmarked = true;
      }
    }

    return CandidateEntity(
      id: candidateId,
      name: '',
      profession: '',
      isSaved: isBookmarked,
    );
  }

  Future<CandidateEntity> _fetchCandidateDetail(String candidateId) async {
    final response = await _dioClient.dio.get<dynamic>(
      '${ApiEndpoints.jobSeekers}/$candidateId',
    );
    final body = response.data;
    if (body is Map<String, dynamic>) {
      final data = body['data'];
      if (data is Map<String, dynamic>) {
        final candidateJson = data['candidate'] is Map<String, dynamic>
            ? data['candidate'] as Map<String, dynamic>
            : data;
        return CandidateModel.fromJson(candidateJson);
      }
    }
    throw const ServerException(500, 'Failed to fetch candidate details', null);
  }
}
