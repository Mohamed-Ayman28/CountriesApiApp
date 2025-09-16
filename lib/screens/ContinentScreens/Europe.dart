import 'package:countries_app/widgets/CustomCountryList.dart';
import 'package:countries_app/widgets/customApp_detailsScreen.dart';

import 'package:flutter/material.dart';

class Europe extends StatelessWidget {
  const Europe({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarDetailsScreen(text: "Europe Countries"),
      body: const CustomCountryList(
        emptyMsg: "No European Countries Found",
        continent: "Europe",
      ),
    );
  }
}
