import 'package:countries_app/consts/constants.dart';
import 'package:countries_app/helpers/2helper.dart';
import 'package:countries_app/models/country_model.dart';
import 'package:flutter/material.dart';

class CountryDetailsScreen extends StatefulWidget {
  final CountryModel country;

  const CountryDetailsScreen({super.key, required this.country});

  @override
  State<CountryDetailsScreen> createState() => _CountryDetailsScreenState();
}

class _CountryDetailsScreenState extends State<CountryDetailsScreen> {
  CountryModel? detailedCountry;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchDetailedData();
  }

  Future<void> _fetchDetailedData() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });

      final countryName = widget.country.name?.common;
      if (countryName != null) {
        final detailed = await CountryHelper.fetchCountryDetails(countryName);
        if (detailed != null) {
          setState(() {
            detailedCountry = detailed;
            isLoading = false;
          });
          return;
        }
      }

      setState(() {
        detailedCountry = widget.country;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        detailedCountry = widget.country;
        isLoading = false;
        errorMessage = "Could not load detailed information";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final country = detailedCountry ?? widget.country;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: appColors.background,
        foregroundColor: Colors.blueGrey,
        title: Text(
          country.name?.common ?? "Unknown",
          style: const TextStyle(fontFamily: "Stickers", fontSize: 50),
        ),
        centerTitle: true,
        actions: [
          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (errorMessage != null)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning, color: Colors.orange.shade700),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        errorMessage!,
                        style: TextStyle(color: Colors.orange.shade700),
                      ),
                    ),
                  ],
                ),
              ),

            _buildFlagSection(country),

            const SizedBox(height: 20),

            _infoRow("Official Name", country.name?.official),
            _infoRow("Capital", _getCapitalString(country)),
            _infoRow("Continent", _getContinentsString(country)),
            _infoRow("Population", _getPopulationString(country)),
            _infoRow("Area", _getAreaString(country)),
            _infoRow("FIFA Code", country.fifa),
            _infoRow("Status", _getStatusString(country)),
            _infoRow("Independent", _getIndependenceString(country)),
            _infoRow("Languages", _getLanguagesString(country)),
          ],
        ),
      ),
    );
  }

  Widget _buildFlagSection(CountryModel country) {
    if (country.flags?.png != null && country.flags!.png!.isNotEmpty) {
      return Image.network(
        country.flags!.png!,
        width: double.infinity,
        height: 150,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            height: 150,
            alignment: Alignment.center,
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                  : null,
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 150,
            alignment: Alignment.center,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.flag, size: 50, color: Colors.grey),
                SizedBox(height: 8),
                Text(
                  "Flag not available",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        },
      );
    } else {
      return Container(
        height: 150,
        alignment: Alignment.center,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.flag, size: 50, color: Colors.grey),
            SizedBox(height: 8),
            Text("Flag not available", style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }
  }

  String _getCapitalString(CountryModel country) {
    if (country.capital == null || country.capital!.isEmpty) {
      return "N/A";
    }
    return country.capital!.join(", ");
  }

  String _getContinentsString(CountryModel country) {
    if (country.continents == null || country.continents!.isEmpty) {
      return "N/A";
    }
    return country.continents!.join(", ");
  }

  String _getPopulationString(CountryModel country) {
    if (country.population == null || country.population! <= 0) {
      return "N/A";
    }
    return "${country.population!.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}";
  }

  String _getAreaString(CountryModel country) {
    if (country.area == null || country.area! <= 0) {
      return "N/A";
    }
    final formattedArea = country.area!
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
    return "$formattedArea km²";
  }

  String _getStatusString(CountryModel country) {
    if (country.status == null || country.status!.isEmpty) {
      return "N/A";
    }
    String status = country.status!.replaceAll('-', ' ');
    return status
        .split(' ')
        .map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1).toLowerCase();
        })
        .join(' ');
  }

  String _getIndependenceString(CountryModel country) {
    if (country.independent == null) {
      return "N/A";
    }
    return country.independent! ? "Yes" : "No";
  }

  String _getLanguagesString(CountryModel country) {
    if (country.languages?.allLanguages == null ||
        country.languages!.allLanguages!.isEmpty) {
      return "N/A";
    }
    return country.languages!.allLanguages!.values.join(", ");
  }

  Widget _infoRow(String label, String? value) {
    final displayValue = (value == null || value.isEmpty) ? "N/A" : value;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              "$label:",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
                fontSize: 18,
              ),
            ),
          ),
          Expanded(
            child: Text(
              displayValue,
              style: TextStyle(
                color: displayValue == "N/A"
                    ? Colors.grey.shade400
                    : Colors.grey,
                fontSize: 18,
                fontStyle: displayValue == "N/A"
                    ? FontStyle.italic
                    : FontStyle.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
