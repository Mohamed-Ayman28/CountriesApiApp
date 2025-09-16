import 'dart:convert';
import 'dart:io';
import 'package:countries_app/models/country_model.dart';
import 'package:http/http.dart' as http;

class CountryHelper {
  static const String _listUrl =
      "https://restcountries.com/v3.1/all?fields=name,population,continents,flags";

  static const String _detailUrl =
      "https://restcountries.com/v3.1/all?fields=name,capital,population,independent,status,continents,languages,flags,area,fifa";

  // Fetch minimal data (list screen)
  static Future<List<CountryModel>> fetchCountriesForList() async {
    return _fetchCountries(_listUrl);
  }

  // Fetch full data (details screen)
  static Future<List<CountryModel>> fetchCountriesForDetails() async {
    return _fetchCountries(_detailUrl);
  }

  static Future<CountryModel?> fetchCountryDetails(String countryName) async {
    final url =
        "https://restcountries.com/v3.1/name/${Uri.encodeComponent(countryName)}?fields=name,capital,population,independent,status,continents,languages,flags,area,fifa";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        if (data.isNotEmpty) {
          return CountryModel.fromJson(data[0]);
        }
        return null;
      } else {
        throw Exception("Failed to load country details");
      }
    } on SocketException {
      throw Exception("No internet connection");
    } on FormatException {
      throw Exception("Invalid response format");
    } catch (_) {
      throw Exception("Something went wrong while fetching country details");
    }
  }

  static Future<List<CountryModel>> _fetchCountries(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        return data
            .whereType<Map<String, dynamic>>()
            .map((json) => CountryModel.fromJson(json))
            .where((c) => c.name?.common != null && c.name!.common!.isNotEmpty)
            .toList();
      } else {
        throw Exception("Failed to load countries");
      }
    } on SocketException {
      throw Exception("No internet connection");
    } on FormatException {
      throw Exception("Invalid response format");
    } catch (_) {
      throw Exception("Something went wrong while fetching countries");
    }
  }
}
