// To parse this JSON data, do
//
//     final country = countryFromJson(jsonString);

import 'dart:convert';

Seasons countryFromJson(String str) => Seasons.fromJson(json.decode(str));

String countryToJson(Seasons data) => json.encode(data.toJson());

class Seasons {
  List<Season> seasons;

  Seasons({
    required this.seasons,
  });

  factory Seasons.fromJson(Map<String, dynamic> json) => Seasons(
    seasons: List<Season>.from(json["seasons"].map((x) => Season.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "seasons": List<dynamic>.from(seasons.map((x) => x.toJson())),
  };
}

class Season {
  String strSeason;

  Season({
    required this.strSeason,
  });

  factory Season.fromJson(Map<String, dynamic> json) => Season(
    strSeason: json["strSeason"],
  );

  Map<String, dynamic> toJson() => {
    "strSeason": strSeason,
  };
}
