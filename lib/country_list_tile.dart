import 'package:flutter/material.dart';
//import 'package:cached_network_image/cached_network_image.dart';
import 'package:leagues_app/country.dart';

class CountryListTile extends StatelessWidget {
  final Country country;

  CountryListTile({required this.country});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // leading: CachedNetworkImage(
      //   imageUrl: country.flag,
      //   placeholder: (context, url) => CircularProgressIndicator(),
      //   errorWidget: (context, url, error) => Icon(Icons.error),
      // ),
      title: Text(country.countries.toString()),
      onTap: () {
        Navigator.pushNamed(context, '/country/${country.countries.toString()}');
      },
    );
  }
}