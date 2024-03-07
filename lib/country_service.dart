import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:leagues_app/TeamsPage.dart';
import 'package:leagues_app/country.dart';
import 'package:leagues_app/leagues_page.dart';

class CountryListPage extends StatefulWidget {
  @override
  _CountryListPageState createState() => _CountryListPageState();
}

class _CountryListPageState extends State<CountryListPage> {
  List<CountryElement> countrie = [];
  List<CountryElement> countrySearch = [];
  TextEditingController searchController = TextEditingController();

  void _searchCountries(String value) {
    setState(() {
      if(value.isNotEmpty){
        countrySearch =countrie.where((element) =>
            element.nameEn.toLowerCase().contains(value.toLowerCase())).toList();
      }else{
        countrySearch = countrie;
      }
    });
  }
  Future<Country?> fetchCountries() async {
    var url = Uri.parse(
        'https://www.thesportsdb.com/api/v1/json/3/all_countries.php');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      return countryFromJson(response.body);
      // var data = json.decode(response.body);
      // setState(() {
      //   countries = data['countries'];
      // });
    } else {
      print('Failed to fetch countries');
    }
    return null;
  }

  // void navigateToLeaguesPage(CountryElement countryName) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //         builder: (context) => LeaguesPage(countryName: countrie[index]["nameEn"])),
  //   );
  // }

  bool isloading = true;

  @override
  void initState() {
    fetchCountries().then((value) {
      if (value != null) {
        setState(() {
          countrie = value.countries;
          countrySearch=countrie;
          isloading = false;
        });
        print('dddddddddddd');
        super.initState();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Country List'),
      ),
      body: isloading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: searchController,
                    decoration: const InputDecoration(
                      labelText: 'Search',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      _searchCountries(value);
                    },
                  ),
                ),
                Expanded(

                  child: ListView.builder(
                    itemCount: countrySearch.length,
                    itemBuilder: (context, index) {

                      return
                        ListTile(

                        title:   Text(countrySearch[index].nameEn),
                        

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LeaguesPage(countryName: countrySearch[index].nameEn),
                            ),
                          );
                           // navigateToLeaguesPage(countrie[index]);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

// import 'package:sports_app/utils/constants.dart';

// class CountryService {
//   Future<List<Country>> fetchCountries() async {
//     final response = await http.get(Uri.parse('http://www.thesportsdb.com/api/v1/json/3/all_countries.php'));
//
//     if (response.statusCode == 200) {
//       var jsonBody = json.decode(response.body);
//       var countriesJson = jsonBody['countries'] as List<dynamic>;
//
//       var countries = countriesJson.map((countryJson) => Country.fromJson(countryJson)).toList();
//
//       print('jjjjjjjjjjjjjjjjjjjj');
//       return countries;
//     } else {
//       throw Exception('Failed to load countries');
//     }
//   }
// }
