import 'package:countries_app/widgets/CustomCountryList.dart';
import 'package:countries_app/widgets/customApp_detailsScreen.dart';
import 'package:flutter/material.dart';

class Southamerica extends StatelessWidget {
  const Southamerica({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarDetailsScreen(text: "South America Countries"),
      body: CustomCountryList(
        emptyMsg: "No South American Countries Found",
        continent: "South America",
      ),
    );
  }
}
