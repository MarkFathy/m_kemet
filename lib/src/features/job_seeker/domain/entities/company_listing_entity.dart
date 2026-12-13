import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/src/features/auth/domain/entities/country_entity.dart';
import 'package:m_kemet/src/features/job_seeker/domain/entities/profession_entity.dart';

part 'company_listing_entity.freezed.dart';

@freezed
abstract class CompanyListingEntity with _$CompanyListingEntity {
  const CompanyListingEntity._();

  const factory CompanyListingEntity({
    required int id,
    required String companyName,
    int? userId,
    String? industry,
    int? professionId,
    ProfessionEntity? profession,
    String? salary,
    String? age,
    int? countryId,
    CountryEntity? country,
    String? city,
    String? address,
    DateTime? createdAt,
    @Default(false) bool hasApplied,
  }) = _CompanyListingEntity;

  /// Formats numeric salary strings such as "5000.00" as "5000" while
  /// preserving non-zero decimal fractions or non-numeric labels.
  String? get formattedSalary {
    final raw = salary?.trim();
    if (raw == null || raw.isEmpty) return null;
    final parsed = double.tryParse(raw);
    if (parsed == null) return raw;
    if (parsed == parsed.truncateToDouble()) {
      return parsed.toInt().toString();
    }
    return parsed.toStringAsFixed(2);
  }

  /// Combines country flag + name if available.
  String? get countryDisplay {
    final name = country?.name.trim() ?? '';
    if (name.isEmpty) return null;
    final flag = country?.flag?.trim() ?? '';
    return flag.isNotEmpty ? '$flag $name' : name;
  }

  /// Combines country and city for compact cards.
  String? get locationSummary {
    final parts = <String>[
      ?countryDisplay,
      if (city != null && city!.trim().isNotEmpty) city!.trim(),
    ];
    if (parts.isEmpty) return null;
    return parts.join(' • ');
  }

  /// Formatted date (YYYY-MM-DD) for metadata display.
  String? get formattedCreatedDate {
    final dt = createdAt;
    if (dt == null) return null;
    final month = dt.month.toString().padLeft(2, '0');
    final day = dt.day.toString().padLeft(2, '0');
    return '${dt.year}-$month-$day';
  }

  bool get hasOpportunityDetails =>
      (profession != null && profession!.name.trim().isNotEmpty) ||
      (profession?.category != null &&
          profession!.category!.trim().isNotEmpty) ||
      formattedSalary != null ||
      (age != null && age!.trim().isNotEmpty) ||
      (industry != null && industry!.trim().isNotEmpty);

  bool get hasLocationDetails =>
      countryDisplay != null ||
      (city != null && city!.trim().isNotEmpty) ||
      (address != null && address!.trim().isNotEmpty);
}
