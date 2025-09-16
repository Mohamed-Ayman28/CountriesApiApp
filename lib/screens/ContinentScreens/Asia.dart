import 'package:countries_app/widgets/CustomCountryList.dart';
import 'package:countries_app/widgets/customApp_detailsScreen.dart';
import 'package:flutter/material.dart';

class Asia extends StatelessWidget {
  const Asia({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarDetailsScreen(text: "Asia Countries"),
      body: CustomCountryList(
        emptyMsg: "No Asian Countries Found",
        continent: "Asia",
      ),
    );
  }
}
