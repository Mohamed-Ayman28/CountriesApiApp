import 'package:countries_app/widgets/CustomCountryList.dart';
import 'package:countries_app/widgets/customApp_detailsScreen.dart';
import 'package:flutter/material.dart';

class Northamerica extends StatelessWidget {
  const Northamerica({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarDetailsScreen(text: "North America Countries"),
      body: CustomCountryList(
        emptyMsg: "No North American Countries Found",
        continent: "North America",
      ),
    );
  }
}
