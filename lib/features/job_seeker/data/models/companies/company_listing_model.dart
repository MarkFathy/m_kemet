import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m_kemet/features/job_seeker/domain/entities/companies/company_listing_entity.dart';
import 'package:m_kemet/shared/data/models/profession_model.dart';
import 'package:m_kemet/shared/domain/entities/country_entity.dart';
import 'package:m_kemet/shared/domain/entities/profession_entity.dart';

part 'company_listing_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
abstract class CompanyListingModel with _$CompanyListingModel {
  const CompanyListingModel._();

  const factory CompanyListingModel({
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
  }) = _CompanyListingModel;

  factory CompanyListingModel.fromJson(Map<String, dynamic> json) {
    final rawProfession = json['profession'];
    final profession = rawProfession is Map<String, dynamic>
        ? ProfessionModel.fromJson(rawProfession)
        : null;

    final rawCountry = json['country'];
    final country = rawCountry is Map<String, dynamic>
        ? _parseCountry(rawCountry)
        : null;

    final rawCreatedAt = _cleanString(json['created_at']);

    return CompanyListingModel(
      id: _parseInt(json['id']) ?? 0,
      userId: _parseInt(json['user_id']),
      companyName: _cleanString(json['company_name']) ?? '',
      industry: _cleanString(json['industry']),
      professionId: _parseInt(json['profession_id']) ?? profession?.id,
      profession: profession,
      salary: _cleanString(json['salary']),
      age: _cleanString(json['age']),
      countryId: _parseInt(json['country_id']) ?? country?.id,
      country: country,
      city: _cleanString(json['city']),
      address: _cleanString(json['address']),
      createdAt: rawCreatedAt != null ? DateTime.tryParse(rawCreatedAt) : null,
      hasApplied: _parseBool(json['has_applied']) ?? false,
    );
  }

  CompanyListingEntity toEntity() => CompanyListingEntity(
    id: id,
    userId: userId,
    companyName: companyName,
    industry: industry,
    professionId: professionId,
    profession: profession,
    salary: salary,
    age: age,
    countryId: countryId,
    country: country,
    city: city,
    address: address,
    createdAt: createdAt,
    hasApplied: hasApplied,
  );

  static bool? _parseBool(Object? value) {
    if (value == null) return null;
    if (value is bool) return value;
    final str = value.toString().trim().toLowerCase();
    if (str == 'true' || str == '1') return true;
    if (str == 'false' || str == '0') return false;
    return null;
  }

  static CountryEntity _parseCountry(Map<String, dynamic> json) =>
      CountryEntity(
        id: _parseInt(json['id']) ?? 0,
        name: _cleanString(json['name']) ?? '',
        code: _cleanString(json['code']),
        flag: _cleanString(json['flag']),
      );

  static int? _parseInt(Object? value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString().trim());
  }

  static String? _cleanString(Object? value) {
    if (value == null) return null;
    final trimmed = value.toString().trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
