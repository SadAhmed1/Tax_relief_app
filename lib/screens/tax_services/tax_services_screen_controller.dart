import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TaxServicesScreenController extends GetxController {
  int navIndex = 1;

  /// Applies a state change and notifies GetX listeners.
  void run(VoidCallback fn) {
    fn();
    update();
  }
}
