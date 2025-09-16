import 'package:countries_app/screens/ContinentScreens/Africa.dart';
import 'package:countries_app/screens/ContinentScreens/Asia.dart';
import 'package:countries_app/screens/ContinentScreens/Australia.dart';
import 'package:countries_app/screens/ContinentScreens/Europe.dart';
import 'package:countries_app/screens/ContinentScreens/NorthAmerica.dart';
import 'package:countries_app/screens/ContinentScreens/SouthAmerica.dart';

import '../models/continent_model.dart';

class ContinentsList {
  static List<ContinentModel> continents = [
    ContinentModel(
      coninentName: "Africa",
      imagePath: "assets/images/continents/Africa.png",
      page: Africa(),
    ),
    ContinentModel(
      coninentName: "Asia",
      imagePath: "assets/images/continents/Asia.png",
      page: Asia(),
    ),
    ContinentModel(
      coninentName: "Europe",
      imagePath: "assets/images/continents/Europe.png",
      page: Europe(),
    ),
    ContinentModel(
      coninentName: "Australia",
      imagePath: "assets/images/continents/Australia.png",
      page: Australia(),
    ),
    ContinentModel(
      coninentName: "North America",
      imagePath: "assets/images/continents/NorthAmerica.png",
      page: Northamerica(),
    ),
    ContinentModel(
      coninentName: "South America",
      imagePath: "assets/images/continents/SouthAmerica.png",
      page: Southamerica(),
    ),
  ];
}
