import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:leagues_app/teamsModel.dart';

class TeamsPage extends StatefulWidget {
  final String sport;
  final String country;

  TeamsPage({ required this.sport,  required this.country});

  @override
  _TeamsPageState createState() => _TeamsPageState();
}

class _TeamsPageState extends State<TeamsPage> {
  List<dynamic> teams = [];
  TextEditingController searchController = TextEditingController();
  List<dynamic> teamSearch = [];

  void _searchTeams(String value) {
    setState(() {
      if(value.isNotEmpty){
        teamSearch =teams.where((element) =>
            element['strTeam'].toLowerCase().contains(value.toLowerCase())).toList();
      }else{
        teamSearch = teams;
      }
    });
  }


  // void _searchLeague(String value) {
  //   setState(() {
  //     if(value.isNotEmpty) {
  //       teamSearch = teams.where((element) =>
  //           element.teams.toString().toLowerCase().contains(value.toLowerCase()))
  //           .toList();
  //     }else{
  //       teamSearch=teams;
  //     }
  //   });
  // }

  @override
  void initState() {
    super.initState();
    fetchTeams();
  }

  Future<void> fetchTeams() async {
   var encodedSport = Uri.encodeComponent(widget.sport);
   var encodedCountry = Uri.encodeComponent(widget.country);
   var url = Uri.parse('https://www.thesportsdb.com/api/v1/json/3/search_all_teams.php?s=${encodedSport}&c=${encodedCountry}');
    //
    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        teams = data['teams'];
        teamSearch=teams;
      });
    } else {
      print('Failed to fetch teams');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Teams in Season'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                _searchTeams(value);
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: teamSearch.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(teamSearch[index]["strTeam"]),
                  // Add more details or navigate to team details page if needed
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}