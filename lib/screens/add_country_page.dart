import 'package:dars1/models/countries_model.dart';
import 'package:dars1/models/media_model.dart';
import 'package:flutter/material.dart';

class AddCountryPage extends StatefulWidget {
  const AddCountryPage({super.key});

  @override
  State<AddCountryPage> createState() => _AddCountryPageState();
}

class _AddCountryPageState extends State<AddCountryPage> {
  final nameC = TextEditingController();
  final capitalC = TextEditingController();
  final flagC = TextEditingController();

  void save() {
    final country = CountryModel(
      id: DateTime.now().millisecondsSinceEpoch,
      abbreviation: '',
      capital: capitalC.text,
      currency: '',
      name: nameC.text,
      phone: '',
      population: 0,
      media: MediaModel(
        flag: flagC.text,
        emblem: '',
        orthographic: '',
      ),
    );

    Navigator.pop(context, country);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Country")),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(controller: nameC, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: capitalC, decoration: const InputDecoration(labelText: "Capital")),
            TextField(controller: flagC, decoration: const InputDecoration(labelText: "Flag URL")),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: save,
                child: const Text("Create"),
              ),
            )
          ],
        ),
      ),
    );
  }
}