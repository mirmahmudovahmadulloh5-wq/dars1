import 'package:flutter/material.dart';

class ProgressProvider extends ChangeNotifier {
  bool loading1 = false;
  bool loading2 = false;
  bool loading3 = false;

  void start1() {
    loading1 = true;
    notifyListeners();
  }

  void stop1() {
    loading1 = false;
    notifyListeners();
  }

  void start2() {
    loading2 = true;
    notifyListeners();
  }

  void stop2() {
    loading2 = false;
    notifyListeners();
  }

  void start3() {
    loading3 = true;
    notifyListeners();
  }

  void stop3() {
    loading3 = false;
    notifyListeners();
  }
}