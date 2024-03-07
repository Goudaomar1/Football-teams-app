// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:leagues_app/country.dart';
// import 'package:leagues_app/country_service.dart';
// import 'package:leagues_app/country_list_tile.dart';
//
// class CountryListPage extends StatefulWidget {
//   @override
//   _CountryListPageState createState() => _CountryListPageState();
// }
//
// class _CountryListPageState extends State<CountryListPage> {
//   final _controller = TextEditingController();
//   late CountryService _countryService;
//   late List<Country> _countries;
//
//   @override
//   void initState() {
//     super.initState();
//     CountryService().fetchCountries();
//     _countryService = CountryService();
//     _loadCountries();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   Future<void> _loadCountries() async {
//     try {
//       final countries = await _countryService.fetchCountries();
//       setState(() {
//         _countries = countries;
//       });
//     } catch (e) {
//       print(e);
//     }
//   }
//
//
//   void _searchCountries(String query) {
//     setState(() {
//       _countries = _countryService.fetchCountries().then((value) => value.where((country) => country.toString().toLowerCase().contains(query.toLowerCase())).toList()) as List<Country>;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Countries'),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               controller: _controller,
//               decoration: InputDecoration(
//                 labelText: 'Search',
//                 suffixIcon: IconButton(
//                   icon: Icon(Icons.search),
//                   onPressed: () {
//                     _searchCountries(_controller.text);
//                   },
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             child: _controller.text.isNotEmpty
//                 ? ListView.builder(
//               itemCount: _countries.length,
//               itemBuilder: (context, index) {
//                 return CountryListTile(
//                   country: _countries[index],
//                 );
//               },
//             )
//                 : Center(
//               child: CircularProgressIndicator(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }