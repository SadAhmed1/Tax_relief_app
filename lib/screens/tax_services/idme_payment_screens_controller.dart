import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentPortalScreenController extends GetxController {
  String method = 'Bank account';

  /// Applies a state change and notifies GetX listeners.
  void run(VoidCallback fn) {
    fn();
    update();
  }
}
