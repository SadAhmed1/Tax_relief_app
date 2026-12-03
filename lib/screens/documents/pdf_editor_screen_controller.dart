import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PdfEditorScreenController extends GetxController {
  int tool = 0;

  /// Applies a state change and notifies GetX listeners.
  void run(VoidCallback fn) {
    fn();
    update();
  }
}
