import 'package:flutter/material.dart';

class NavbarProvider extends ChangeNotifier {
  int index = 0;

  void changePage(int value) {
    index = value;
    notifyListeners();
  }
}
