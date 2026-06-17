import 'package:dars1/providers/progres_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProgressProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Provider Example")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              provider.loading1
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: provider.start1,
                      child: Text("Start 1"),
                    ),
              ElevatedButton(onPressed: provider.stop1, child: Text("Stop 1")),
            ],
          ),

          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              provider.loading2
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: provider.start2,
                      child: Text("Start 2"),
                    ),
              ElevatedButton(onPressed: provider.stop2, child: Text("Stop 2")),
            ],
          ),

          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              provider.loading3
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: provider.start3,
                      child: Text("Start 3"),
                    ),
              ElevatedButton(onPressed: provider.stop3, child: Text("Stop 3")),
            ],
          ),
        ],
      ),
    );
  }
}
