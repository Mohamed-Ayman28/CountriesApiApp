import 'package:countries_app/widgets/CustomCountryList.dart';
import 'package:countries_app/widgets/customApp_detailsScreen.dart';
import 'package:flutter/material.dart';

class Africa extends StatelessWidget {
  const Africa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarDetailsScreen(text: "Africa Countries"),
      body: CustomCountryList(
        emptyMsg: "No African Countries Found",
        continent: "Africa",
      ),
    );
  }
}
