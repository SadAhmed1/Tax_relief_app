import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SendFaxScreenController extends GetxController {

  /// Applies a state change and notifies GetX listeners.
  void run(VoidCallback fn) {
    fn();
    update();
  }
}
