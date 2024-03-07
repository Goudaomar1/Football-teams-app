// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Sports App',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: CountryListPage(),
//     );
//   }
// }
//
// class CountryListPage extends StatefulWidget {
//   @override
//   _CountryListPageState createState() => _CountryListPageState();
// }
//
// class _CountryListPageState extends State<CountryListPage> {
//   List<dynamic> countries = [];
//   TextEditingController searchController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     fetchCountries();
//   }
//
//   Future<void> fetchCountries() async {
//     var url = Uri.parse('https://www.thesportsdb.com/api/v1/json/3/all_countries.php');
//     var response = await http.get(url);
//
//     if (response.statusCode == 200) {
//       var data = json.decode(response.body);
//       setState(() {
//         countries = data['countries'];
//       });
//     } else {
//       print('Failed to fetch countries');
//     }
//   }
//
//   void navigateToLeaguesPage(String countryName) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => LeaguesPage(countryName: countryName)),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Country List'),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.all(8.0),
//             child: TextField(
//               controller: searchController,
//               decoration: InputDecoration(
//                 labelText: 'Search',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(),
//               ),
//               onChanged: (value) {
//                 // Implement search logic here
//               },
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               itemCount: countries.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(countries[index]['name']),
//                   onTap: () {
//                     navigateToLeaguesPage(countries[index]['name']);
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class LeaguesPage extends StatefulWidget {
//   final String countryName;
//
//   LeaguesPage({required this.countryName});
//
//   @override
//   _LeaguesPageState createState() => _LeaguesPageState();
// }
//
// class _LeaguesPageState extends State<LeaguesPage> {
//   List<dynamic> leagues = [];
//   TextEditingController searchController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     fetchLeagues();
//   }
//
//   Future<void> fetchLeagues() async {
//     var encodedCountryName = Uri.encodeComponent(widget.countryName);
//     var url = Uri.parse('https://www.thesportsdb.com/api/v1/json/3/search_all_leagues.php?c=$encodedCountryName');
//     var response = await http.get(url);
//
//     if (response.statusCode == 200) {
//       var data = json.decode(response.body);
//       setState(() {
//         leagues = data['countrys'];
//       });
//     } else {
//       print('Failed to fetch leagues');
//     }
//   }
//
//   void navigateToSeasonsPage(String leagueId) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => SeasonsPage(leagueId: leagueId)),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Leagues in ${widget.countryName}'),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.all(8.0),
//             child: TextField(
//               controller: searchController,
//               decoration: InputDecoration(
//                 labelText: 'Search',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(),
//               ),
//               onChanged: (value) {
//                 // Implement search logic here
//               },
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               itemCount: leagues.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(leagues[index]['strLeague']),
//                   onTap: () {
//                     navigateToSeasonsPage(leagues[index]['idLeague']);
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class SeasonsPage extends StatefulWidget {
//   final String leagueId;
//
//   SeasonsPage({required this.leagueId});
//
//   @override
//   _SeasonsPageState createState() => _SeasonsPageState();
// }
//
// class _SeasonsPageState extends State<SeasonsPage> {
//   List<dynamic> seasons = [];
//   TextEditingController searchController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     fetchSeasons();
//     Apologies, but I've run out of characters, so I'll continue below.
//
//     ```dart
//     Future<void> fetchSeasons() async {
//     var url = Uri.parse('https://www.thesportsdb.com/api/v1/json/3/search_all_seasons.php?id=${widget.leagueId}');
//     var response = await http.get(url);
//
//     if (response.statusCode == 200) {
//     var data = json.decode(response.body);
//     setState(() {
//     seasons = data['seasons'];
//     });
//     } else {
//     print('Failed to fetch seasons');
//     }
//     }
//
//     void navigateToTeamsPage(String sport, String country) {
//     Navigator.push(
//     context,
//     MaterialPageRoute(builder: (context) => TeamsPage(sport: sport, country: country)),
//     );
//     }
//
//     @override
//     Widget build(BuildContext context) {
//     return Scaffold(
//     appBar: AppBar(
//     title: Text('Seasons in League'),
//     ),
//     body: Column(
//     children: [
//     Padding(
//     padding: EdgeInsets.all(8.0),
//     child: TextField(
//     controller: searchController,
//     decoration: InputDecoration(
//     labelText: 'Search',
//     prefixIcon: Icon(Icons.search),
//     border: OutlineInputBorder(),
//     ),
//     onChanged: (value) {
//     // Implement search logic here
//     },
//     ),
//     ),
//     Expanded(
//     child: ListView.builder(
//     itemCount: seasons.length,
//     itemBuilder: (context, index) {
//     return ListTile(
//     title: Text(seasons[index]['strSeason']),
//     onTap: () {
//     navigateToTeamsPage(seasons[index]['strSport'], seasons[index]['strCountry']);
//     },
//     );
//     },
//     ),
//     ),
//     ],
//     ),
//     );
//     }
//   }
//
//   class TeamsPage extends StatefulWidget {
//   final String sport;
//   final String country;
//
//   TeamsPage({required this.sport, required this.country});
//
//   @override
//   _TeamsPageState createState() => _TeamsPageState();
//   }
//
//   class _TeamsPageState extends State<TeamsPage> {
//   List<dynamic> teams = [];
//   TextEditingController searchController = TextEditingController();
//
//   @override
//   void initState() {
//   super.initState();
//   fetchTeams();
//   }
//
//   Future<void> fetchTeams() async {
//   var encodedSport = Uri.encodeComponent(widget.sport);
//   var encodedCountry = Uri.encodeComponent(widget.country);
//   var url = Uri.parse('https://www.thesportsdb.com/api/v1/json/3/search_all_teams.php?s=$encodedSport&c=$encodedCountry');
//   var response = await http.get(url);
//
//   if (response.statusCode == 200) {
//   var data = json.decode(response.body);
//   setState(() {
//   teams = data['teams'];
//   });
//   } else {
//   print('Failed to fetch teams');
//   }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//   return Scaffold(
//   appBar: AppBar(
//   title: Text('Teams in Season'),
//   ),
//   body: Column(
//   children: [
//   Padding(
//   padding: EdgeInsets.all(8.0),
//   child: TextField(
//   controller: searchController,
//   decoration: InputDecoration(
//   labelText: 'Search',
//   prefixIcon: Icon(Icons.search),
//   border: OutlineInputBorder(),
//   ),
//   onChanged: (value) {
//   // Implement search logic here
//   },
//   ),
//   ),
//   Expanded(
//   child: ListView.builder(
//   itemCount: teams.length,
//   itemBuilder: (context, index) {
//   return ListTile(
//   title: Text(teams[index]['strTeam']),
//   // Add more details or navigate to team details page if needed
//   );
//   },
//   ),
//   ),
//   ],
//   ),
//   );
//   }
//   }