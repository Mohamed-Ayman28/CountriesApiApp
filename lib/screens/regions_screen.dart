import 'package:countries_app/consts/constants.dart';
import 'package:countries_app/lists/continetsList.dart';
import 'package:countries_app/widgets/customContinentGrid.dart';
import 'package:flutter/material.dart';

class RegionsScreen extends StatelessWidget {
  const RegionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: appColors.background),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const Text(
              "Continents",
              style: TextStyle(
                fontFamily: "Stickers",
                fontSize: 45,
                color: Color(0xff605F5D),
              ),
            ),
            Container(height: 5, width: 150, color: Colors.grey),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: ContinentsList.continents.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 14,
                ),
                itemBuilder: (context, index) {
                  final continent = ContinentsList.continents[index];
                  return Customcontinentgrid(continentModel: continent);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
