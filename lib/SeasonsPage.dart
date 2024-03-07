import 'dart:convert';
//import 'dart:js';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:leagues_app/TeamsPage.dart';

class SeasonsPage extends StatefulWidget {
  final String leagueId;
  final String countryName;
  final String sport;




  SeasonsPage({required this.leagueId,required this.countryName, required this.sport});

  @override
  _SeasonsPageState createState() => _SeasonsPageState();
}

class _SeasonsPageState extends State<SeasonsPage> {
  List<dynamic> seasons = [];
  TextEditingController searchController = TextEditingController();
  Future<void> fetchSeasons() async {
    var url = Uri.parse('https://www.thesportsdb.com/api/v1/json/3/search_all_seasons.php?id=${widget.leagueId}');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = json.decode(response.body);
      setState(() {
        seasons = data['seasons'];
      });
    } else {
      print('Failed to fetch seasons');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchSeasons();

    //navigateToTeamsPage

    // void navigateToTeamsPage(String sport, String country) {
    // Navigator.push(
    // context,
    // MaterialPageRoute(builder: (context) => TeamsPage(sport: sport, country: country)),
    // );
    // }


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Seasons in League'),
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
                // Implement search logic here
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: seasons.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(seasons[index]['strSeason']),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => TeamsPage(sport: widget.sport, country: widget.countryName)),

                    );
                  },
                  // navigateToTeamsPage(seasons[index]['strSport'], seasons[index]['strCountry']);

                );
              },
            ),
          ),
        ],
      ),
    );
  }}

