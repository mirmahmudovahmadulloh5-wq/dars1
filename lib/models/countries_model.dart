import 'media_model.dart';

class CountryModel {
  int id;
  String abbreviation;
  String capital;
  String currency;
  String name;
  String phone;
  int population;
  MediaModel media;

  CountryModel({
    required this.id,
    required this.abbreviation,
    required this.capital,
    required this.currency,
    required this.name,
    required this.phone,
    required this.population,
    required this.media,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      abbreviation: (json['abbreviation'] ?? '').toString(),
      capital: (json['capital'] ?? '').toString(),
      currency: (json['currency'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      population: int.tryParse(json['population'].toString()) ?? 0,
      media: MediaModel.fromJson(json['media'] ?? {}),
    );
  }
}