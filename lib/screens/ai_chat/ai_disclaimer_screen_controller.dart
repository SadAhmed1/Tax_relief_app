import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/services/user_service.dart';
import '../../data/session_controller.dart';
import '../../data/token_storage.dart';
import '../../routes.dart';

class AiDisclaimerScreenController extends GetxController {
  bool agreed = true;
  bool isLoading = false;

  void run(VoidCallback fn) {
    fn();
    update();
  }

  Future<void> acceptAndContinue() async {
    if (!agreed) return;
    isLoading = true;
    update();
    try {
      SessionController.to.aiDisclaimerAccepted = true;
      await TokenStorage.setAiDisclaimerAccepted(true);
      if (SessionController.to.isLoggedIn) {
        await UserService.acceptAiDisclaimer();
      }
    } catch (_) {
    } finally {
      isLoading = false;
      update();
    }
    final args = Get.arguments;
    final prompt = args is Map && args['initialPrompt'] is String
        ? args['initialPrompt'] as String
        : '';
    if (prompt.isNotEmpty) {
      Get.offNamed(AppRoutes.chat, arguments: {'initialPrompt': prompt});
    } else {
      Get.offNamed(AppRoutes.newChat);
    }
  }
}
