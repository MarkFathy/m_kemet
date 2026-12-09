import 'package:m_kemet/src/core/helpers/cache_service.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_entity.dart';
import 'package:m_kemet/src/features/company/domain/entities/candidate_filter_entity.dart';

abstract class CandidateLocalDataSource {
  Future<List<CandidateEntity>> getCandidates();
  Future<List<CandidateEntity>> filterCandidates(CandidateFilterEntity filter);
  Future<List<CandidateEntity>> getSavedCandidates();
  Future<CandidateEntity> toggleSaveCandidate(String candidateId);

  bool isCandidateContactRequested(String identifier);
  String? getCachedContactStatus(String identifier);
  Future<void> cacheCandidateContactRequest(
    String identifier,
    String statusLabel,
  );
  Future<void> clearCandidateContactRequestCache(String identifier);
  Future<void> clearAllContactRequestCaches();
}

class CandidateLocalDataSourceImpl implements CandidateLocalDataSource {
  static const String _requestedCandidatesKey =
      'cached_contact_requested_candidate_ids';
  static const String _contactStatusPrefix = 'cached_contact_status_';

  static String _normalizeArabic(String text) => text
      .trim()
      .toLowerCase()
      .replaceAll('أ', 'ا')
      .replaceAll('إ', 'ا')
      .replaceAll('آ', 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي')
      .replaceAll('ـ', '')
      .replaceAll(RegExp(r'\s+'), ' ');

  @override
  Future<List<CandidateEntity>> getCandidates() async => const [];

  @override
  Future<List<CandidateEntity>> filterCandidates(
    CandidateFilterEntity filter,
  ) async => const [];

  @override
  Future<List<CandidateEntity>> getSavedCandidates() async => const [];

  @override
  Future<CandidateEntity> toggleSaveCandidate(String candidateId) async =>
      CandidateEntity(id: candidateId, name: '', profession: '');

  @override
  bool isCandidateContactRequested(String identifier) {
    try {
      if (identifier.trim().isEmpty) return false;
      final cached = CacheStorage.read(_requestedCandidatesKey);
      if (cached is List) {
        final clean = _normalizeArabic(identifier);
        return cached.any(
          (e) =>
              _normalizeArabic(e.toString()) == clean ||
              e.toString() == identifier.trim(),
        );
      }
    } on Object catch (_) {}
    return false;
  }

  @override
  String? getCachedContactStatus(String identifier) {
    try {
      if (identifier.trim().isEmpty) return null;
      final val = CacheStorage.read(
        '$_contactStatusPrefix${identifier.trim()}',
      );
      return val?.toString();
    } on Object catch (_) {}
    return null;
  }

  @override
  Future<void> cacheCandidateContactRequest(
    String identifier,
    String statusLabel,
  ) async {
    try {
      final clean = identifier.trim();
      if (clean.isEmpty) return;
      final cached = CacheStorage.read(_requestedCandidatesKey);
      var list = <String>[];
      if (cached is List) {
        list = cached.map((e) => e.toString()).toList();
      }
      if (!list.contains(clean)) {
        list.add(clean);
        await CacheStorage.write(_requestedCandidatesKey, list);
      }
      await CacheStorage.write('$_contactStatusPrefix$clean', statusLabel);
    } on Object catch (_) {}
  }

  @override
  Future<void> clearCandidateContactRequestCache(String identifier) async {
    try {
      final clean = identifier.trim();
      if (clean.isEmpty) return;
      final cached = CacheStorage.read(_requestedCandidatesKey);
      if (cached is List) {
        final norm = _normalizeArabic(clean);
        final list = cached.map((e) => e.toString()).toList()
          ..removeWhere(
            (e) => _normalizeArabic(e) == norm || e.trim() == clean,
          );
        await CacheStorage.write(_requestedCandidatesKey, list);
      }
      await CacheStorage.delete('$_contactStatusPrefix$clean');
    } on Object catch (_) {}
  }

  @override
  Future<void> clearAllContactRequestCaches() async {
    try {
      final cached = CacheStorage.read(_requestedCandidatesKey);
      if (cached is List) {
        for (final entry in cached) {
          final clean = entry.toString().trim();
          if (clean.isNotEmpty) {
            await CacheStorage.delete('$_contactStatusPrefix$clean');
          }
        }
      }
      await CacheStorage.delete(_requestedCandidatesKey);
    } on Object catch (_) {}
  }
}
