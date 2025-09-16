import 'package:countries_app/consts/constants.dart';
import 'package:countries_app/models/continent_model.dart';
import 'package:flutter/material.dart';

class Customcontinentgrid extends StatelessWidget {
  final ContinentModel continentModel;

  const Customcontinentgrid({super.key, required this.continentModel});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: appColors.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.all(12),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => continentModel.page),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            continentModel.imagePath,
            height: 90,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 8),
          Text(
            continentModel.coninentName,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 17,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
