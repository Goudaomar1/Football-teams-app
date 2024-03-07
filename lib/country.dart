// To parse this JSON data, do

import 'dart:convert';

//final country = countryFromJson(json.toString());


Country countryFromJson(String str) => Country.fromJson(json.decode(str));

String countryToJson(Country data) => json.encode(data.toJson());

class Country {
  List<CountryElement> countries;

  Country({
    required this.countries,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
    countries: List<CountryElement>.from(json["countries"].map((x) => CountryElement.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "countries": List<dynamic>.from(countries.map((x) => x.toJson())),
  };
}

class CountryElement {
  String nameEn;

  CountryElement({
    required this.nameEn,
  });

  factory CountryElement.fromJson(Map<String, dynamic> json) => CountryElement(
    nameEn: json["name_en"],
  );

  Map<String, dynamic> toJson() => {
    "name_en": nameEn,
  };
}
