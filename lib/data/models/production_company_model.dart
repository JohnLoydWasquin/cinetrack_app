// lib/data/models/production_company_model.dart
//
// PURPOSE
// -------
// Data Transfer Object for a TMDB production company (found on the
// /movie/{id} details response, under "production_companies").

import 'package:cinetrack/domain/entities/production_company_entity.dart';

class ProductionCompanyModel extends ProductionCompanyEntity {
  const ProductionCompanyModel({
    required super.id,
    required super.name,
    super.logoPath,
    super.originCountry,
  });

  factory ProductionCompanyModel.fromJson(Map<String, dynamic> json) {
    return ProductionCompanyModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'Unknown',
      logoPath: json['logo_path'] as String?,
      originCountry: json['origin_country'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'logo_path': logoPath,
        'origin_country': originCountry,
      };
}
