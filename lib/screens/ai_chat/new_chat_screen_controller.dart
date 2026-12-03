import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/services/chat_service.dart';
import '../../data/session_controller.dart';

class NewChatScreenController extends GetxController {
  final controller = TextEditingController();
  List<String> suggestions = const [];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) _loadSuggestions();
  }

  Future<void> _loadSuggestions() async {
    try {
      suggestions = await ChatService.suggestions();
      update();
    } catch (_) {}
  }

  @override
  void onClose() {
    controller.dispose();
    super.onClose();
  }
}
