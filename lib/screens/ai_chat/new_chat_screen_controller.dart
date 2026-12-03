import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewChatScreenController extends GetxController {
  final controller = TextEditingController();

  @override
  void onClose() {
    controller.dispose();
    super.onClose();
  }
}
