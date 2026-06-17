import 'dart:convert';
import 'package:dars1/models/countries_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CountryProvider extends ChangeNotifier {
  final String baseUrl = "https://68a9cff5b115e67576ec277d.mockapi.io/users";

  List<CountryModel> countries = [];
  bool loading = false;

  Future<void> getCountries() async {
    loading = true;
    notifyListeners();

    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      countries = (data as List).map((e) => CountryModel.fromJson(e)).toList();
    }

    loading = false;
    notifyListeners();
  }

  Future<void> addCountry({
    required String name,
    required String capital,
  }) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "capital": capital}),
    );

    await getCountries();
  }

  Future<void> updateCountry({
    required String id,
    required String name,
    required String capital,
  }) async {
    await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "capital": capital}),
    );

    await getCountries();
  }

  Future<void> deleteCountry(String id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));

    await getCountries();
  }
}
