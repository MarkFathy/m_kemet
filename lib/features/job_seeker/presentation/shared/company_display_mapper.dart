import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';

extension CompanyListingDisplay on CompanyListingEntity {
  /// Formats numeric salary strings such as "5000.00" as "5000" while
  /// preserving non-zero decimal fractions or non-numeric labels.
  String? get displayFormattedSalary {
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
  String? get displayCountry {
    final name = country?.name.trim() ?? '';
    if (name.isEmpty) return null;
    final flag = country?.flag?.trim() ?? '';
    return flag.isNotEmpty ? '$flag $name' : name;
  }

  /// Combines country and city for compact cards.
  String? get displayLocationSummary {
    final parts = <String>[
      ?displayCountry,
      if (city != null && city!.trim().isNotEmpty) city!.trim(),
    ];
    if (parts.isEmpty) return null;
    return parts.join(' • ');
  }

  /// Formatted date (YYYY-MM-DD) for metadata display.
  String? get displayCreatedDate {
    final dt = createdAt;
    if (dt == null) return null;
    final month = dt.month.toString().padLeft(2, '0');
    final day = dt.day.toString().padLeft(2, '0');
    return '${dt.year}-$month-$day';
  }

  String? get subtitle {
    final trimmedIndustry = industry?.trim();
    if (trimmedIndustry != null && trimmedIndustry.isNotEmpty) {
      return trimmedIndustry;
    }
    final category = profession?.category?.trim();
    if (category != null && category.isNotEmpty) {
      return category;
    }
    return null;
  }

  bool get isAgeNumeric {
    final trimmed = age?.trim();
    if (trimmed == null || trimmed.isEmpty) return false;
    return RegExp(r'^\d+$').hasMatch(trimmed);
  }
}
