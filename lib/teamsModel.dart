// To parse this JSON data, do
//
//     final country = countryFromJson(jsonString);

import 'dart:convert';

Teams countryFromJson(String str) => Teams.fromJson(json.decode(str));

String countryToJson(Teams data) => json.encode(data.toJson());

class Teams {
  List<Map<String, String?>> teams;

  Teams({
    required this.teams,
  });

  factory Teams.fromJson(Map<String, dynamic> json) => Teams(
    teams: List<Map<String, String?>>.from(json["teams"].map((x) => Map.from(x).map((k, v) => MapEntry<String, String?>(k, v)))),
  );

  Map<String, dynamic> toJson() => {
    "teams": List<dynamic>.from(teams.map((x) => Map.from(x).map((k, v) => MapEntry<String, dynamic>(k, v)))),
  };
}
// class Team {
//  String strTeam;
// }
//   teams({required this.strTeam;});
//
//   factory Team.fromJson(Map<String, dynamic> json) =>
//       Team( strTeam;: json["strTeam"]
//       );
