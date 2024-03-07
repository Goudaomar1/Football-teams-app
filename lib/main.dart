import 'package:flutter/material.dart';
import 'package:leagues_app/country.dart';
import 'package:provider/provider.dart';
import 'package:leagues_app/country_service.dart';
import 'package:leagues_app/country_list_page.dart';
import 'package:leagues_app/country_page.dart';

void main() {
  runApp(
  const  MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sports App',
      theme: ThemeData(
    primarySwatch: Colors.blue,
    ),
    home: CountryListPage(),
    // routes: {
    // 'http://www.thesportsdb.com/api/v1/json/3/all_countries.php': (context) => CountryListPage(),
    // 'http://www.thesportsdb.com/api/v1/json/3/search_all_leagues.php?c={country_name}': (context) {
    // //final name = ModalRoute.of(context)!.settings.arguments as String;
    // //final country = context.watch<CountryService>().fetchCountries(name);
    // return CountryPage(country:country );
    // },
    // },
    );
  }
}