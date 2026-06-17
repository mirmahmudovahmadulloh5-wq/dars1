import 'dart:convert';
import 'package:dars1/models/countries_model.dart';
import 'package:http/http.dart' as http;


class CountryRepository {
  Future<List<CountryModel>> getCountries() async {
    final res = await http.get(
      Uri.parse("https://68a9cff5b115e67576ec277d.mockapi.io/users"),
    );

    final data = jsonDecode(res.body);

    return (data as List)
        .map((e) => CountryModel.fromJson(e))
        .toList();
  }}