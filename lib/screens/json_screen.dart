import 'package:dars1/providers/country_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class JsonScreen extends StatefulWidget {
  const JsonScreen({super.key});

  @override
  State<JsonScreen> createState() => _JsonScreenState();
}

class _JsonScreenState extends State<JsonScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<CountryProvider>().getCountries();
    });
  }

  void addDialog() {
    final name = TextEditingController();
    final capital = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title:  Text("Add Country"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration:  InputDecoration(hintText: "Country"),
            ),
            TextField(
              controller: capital,
              decoration: InputDecoration(hintText: "Capital"),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              await context.read<CountryProvider>().addCountry(
                name: name.text,
                capital: capital.text,
              );

              Navigator.pop(context);
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }

  void updateDialog(int index) {
    final provider = context.read<CountryProvider>();

    final country = provider.countries[index];

    final name = TextEditingController(text: country.name);
    final capital = TextEditingController(text: country.capital);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title:  Text("Update"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name),
            TextField(controller: capital),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              await provider.updateCountry(
                id: country.id.toString(),
                name: name.text,
                capital: capital.text,
              );

              Navigator.pop(context);
            },
            child: Text("Update"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CountryProvider>();

    return Scaffold(
      appBar: AppBar(title:  Text("Countries CRUD")),
      floatingActionButton: FloatingActionButton(
        onPressed: addDialog,
        child: Icon(Icons.add),
      ),
      body: provider.loading
          ?  Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.countries.length,
              itemBuilder: (_, index) {
                final c = provider.countries[index];

                return Card(
                  child: ListTile(
                    title: Text(c.name),
                    subtitle: Text(c.capital),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            updateDialog(index);
                          },
                          icon:  Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () async {
                            await provider.deleteCountry(c.id.toString());
                          },
                          icon:  Icon(Icons.delete),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
