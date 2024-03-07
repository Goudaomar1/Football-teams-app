import 'dart:convert';


LeaguesReponse leaguesReponseFromJson(String str) =>
    LeaguesReponse.fromJson(json.decode(str));

String leaguesReponseToJson(LeaguesReponse data) => json.encode(data.toJson());

class LeaguesReponse {
  List<League> leagues;

  LeaguesReponse({required this.leagues});

  factory LeaguesReponse.fromJson(Map<String, dynamic> json) => LeaguesReponse(
    leagues:
    List<League>.from(json["countries"].map((x) => League.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "countries": List<dynamic>.from(leagues.map((x) => x.toJson())),
  };
}

class League {
  String strSport;
  String idLeague;
  String strLeague;
  String? intDivision;

  League({required this.strSport, required this.idLeague, required this.strLeague, this.intDivision});

  factory League.fromJson(Map<String, dynamic> json) =>
      League(strSport: json["strSport"],
          idLeague: json["idLeague"],
          strLeague:json["strLeague"] );

  Map<String, dynamic> toJson() => {"strSport": strSport, 'idLeague': idLeague, "strLeague":strLeague};
}
