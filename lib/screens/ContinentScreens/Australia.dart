import 'package:countries_app/widgets/CustomCountryList.dart';
import 'package:countries_app/widgets/customApp_detailsScreen.dart';
import 'package:flutter/material.dart';

class Australia extends StatelessWidget {
  const Australia({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarDetailsScreen(text: "Australia Countries"),
      body: CustomCountryList(
        emptyMsg: "No Australian Countries Found",
        continent: "Oceania",
      ),
    );
  }
}
