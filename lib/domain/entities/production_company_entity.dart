// lib/domain/entities/production_company_entity.dart
//
// PURPOSE
// -------
// Pure business object representing a movie's production company.

class ProductionCompanyEntity {
  final int id;
  final String name;
  final String? logoPath;
  final String? originCountry;

  const ProductionCompanyEntity({
    required this.id,
    required this.name,
    this.logoPath,
    this.originCountry,
  });
}
