import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DocumentCategoriesScreenController extends GetxController {
  String query = '';

  void run(VoidCallback fn) {
    fn();
    update();
  }
}
