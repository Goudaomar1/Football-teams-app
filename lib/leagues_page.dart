import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:leagues_app/SeasonsPage.dart';
import 'package:leagues_app/TeamsPage.dart';
import 'package:leagues_app/country.dart';

import 'leagueModel.dart';

class LeaguesPage extends StatefulWidget {
   final String countryName;

  LeaguesPage({required this.countryName});

  @override
  _LeaguesPageState createState() => _LeaguesPageState();
}

class _LeaguesPageState extends State<LeaguesPage> {
  List<dynamic> league = [];
  TextEditingController searchController = TextEditingController();
  List<dynamic> leagueSearch = [];

  void _searchLeague(String value) {
    setState(() {
      if(value.isNotEmpty) {
        leagueSearch = league.where((element) =>
            element['strLeague'].toLowerCase().contains(value.toLowerCase()))
            .toList();
      }else{
        leagueSearch=league;
      }
      });
  }

  @override
  void initState() {
    super.initState();
    fetchLeagues();
    // .then((value) {
    //   if(value!=null){
    //     league=value.leagues;
    //     leagueSearch=league;
       setState(() {
       });
        print("dddddddddddd55555dddd");
      }
  Future<void> fetchLeagues() async {
    setState(() {
      // isLoading = true;
    });
    final response = await http.get(
      Uri.parse(
          'http://www.thesportsdb.com/api/v1/json/3/search_all_leagues.php?c=${widget
              .countryName}'),
    ).then((value) {
      final data = jsonDecode(value.body);
      league = data['countries'];
      leagueSearch=league;
    });
    setState(() {
      // isLoading = false;
    });
  }

  //
  // Future<void> fetchLeagues() async {
  //   //var encodedCountryName = Uri.encodeComponent(widget.countryName);
  //   var url = Uri.parse('http://www.thesportsdb.com/api/v1/json/3/search_all_leagues.php?c=${widget.countryName}');
  //   var response = await http.get(url).then((value) {
  //     final data = jsonDecode(value.body);
  //     league = data['countries'];
  //     leagueSearch=league;
  //   });

//     if (response.statusCode == 200) {
//       print('gggggggggggggg');
// return
//       leaguesReponseFromJson(response.body);
//       // var data = json.decode(response.body);
//       // setState(() {
//       //   leagues = data['country'];
//       // });
//     } else {
//       print('Failed to fetch leagues');
//     }
//     return null;
//   }

  void navigateToSeasonsPage( int index) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SeasonsPage(leagueId: leagueSearch[index]["idLeague"], countryName: widget.countryName, sport:leagueSearch[index]["strLeague"] ,)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Leagues in ${widget.countryName}'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(
                labelText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                _searchLeague(value);
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount:  leagueSearch.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(leagueSearch[index]["strLeague"] ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SeasonsPage(
                          leagueId: leagueSearch[index]["idLeague"],
                          sport: leagueSearch[index]["strSport"],
                          countryName: widget.countryName,
                          /*leagueSearch[index]["idLeague"]*/
                        ),
                      ),
                    );
                  },
                 //  onTap: () {
                 // //  navigateToSeasonsPage(leagueSearch[index]['idLeague']);
                 //   },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}