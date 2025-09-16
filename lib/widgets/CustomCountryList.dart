import 'package:countries_app/helpers/2helper.dart';
import 'package:countries_app/models/country_model.dart';
import 'package:countries_app/widgets/customCardWidget.dart';
import 'package:flutter/material.dart';

class CustomCountryList extends StatefulWidget {
  const CustomCountryList({
    super.key,
    required this.emptyMsg,
    required this.continent,
  });

  final String emptyMsg;
  final String continent;

  @override
  State<CustomCountryList> createState() => _CustomCountryListState();
}

class _CustomCountryListState extends State<CustomCountryList> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Container(height: 5, width: double.infinity, color: Colors.grey),
          const SizedBox(height: 15),
          TextField(
            onChanged: (value) {
              setState(() {
                searchQuery = value.toLowerCase();
              });
            },
            style: const TextStyle(color: Colors.blue, fontSize: 16),
            cursorColor: Colors.red,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              hintText: "Search for a country...",
              hintStyle: const TextStyle(color: Colors.grey),
              prefixIcon: const Icon(Icons.search, color: Colors.blueGrey),
            ),
          ),
          const SizedBox(height: 5),
          Expanded(
            child: FutureBuilder<List<CountryModel>>(
              future: CountryHelper.fetchCountriesForList(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error,
                          size: 100,
                          color: Colors.blueGrey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Error: ${snapshot.error}",
                          style: const TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error, color: Colors.blueGrey, size: 70),
                        Text(
                          "No data Found",
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontStyle: FontStyle.italic,
                            fontSize: 30,
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  final countries = snapshot.data!
                      .where(
                        (c) =>
                            c.continents != null &&
                            c.continents!.any(
                              (cont) => cont.toLowerCase().contains(
                                widget.continent.toLowerCase(),
                              ),
                            ),
                      )
                      .where(
                        (c) =>
                            c.name?.common?.toLowerCase().contains(
                              searchQuery,
                            ) ??
                            false,
                      )
                      .toList();

                  if (countries.isEmpty) {
                    return Center(
                      child: Text(
                        widget.emptyMsg,
                        style: const TextStyle(
                          color: Colors.blueGrey,
                          fontSize: 20,
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: countries.length,
                    itemBuilder: (context, index) {
                      final country = countries[index];
                      return CustomCardWidget(country: country);
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
