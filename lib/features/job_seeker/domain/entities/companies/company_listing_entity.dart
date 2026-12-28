import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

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

  bool get hasOpportunityDetails =>
      (profession != null && profession!.name.trim().isNotEmpty) ||
      (profession?.category != null &&
          profession!.category!.trim().isNotEmpty) ||
      (salary != null && salary!.trim().isNotEmpty) ||
      (age != null && age!.trim().isNotEmpty) ||
      (industry != null && industry!.trim().isNotEmpty);

  bool get hasLocationDetails =>
      (country != null && country!.name.trim().isNotEmpty) ||
      (city != null && city!.trim().isNotEmpty) ||
      (address != null && address!.trim().isNotEmpty);
}
