// lib/models/country.dart
class Country {
  final String name;
  final String capital;
  final int population; // en habitants (ex : 67000000)
  final int area; // superficie en km2
  final String language;
  final String flagAsset; // chemin vers asset (ex: assets/flags/france.png)

  Country({
    required this.name,
    required this.capital,
    required this.population,
    required this.area,
    required this.language,
    required this.flagAsset,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name'] as String,
      capital: json['capital'] as String,
      population: json['population'] as int,
      area: json['area'] as int,
      language: json['language'] as String,
      flagAsset: json['flagAsset'] as String,
    );
  }
}
