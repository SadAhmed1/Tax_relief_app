import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/auth_service.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';

class ForgotPasswordScreenController extends GetxController {
  final emailController = TextEditingController(text: 'tanzidaqwe@gmail.com');
  bool isLoading = false;

  void run(VoidCallback fn) {
    fn();
    update();
  }

  Future<void> sendCode(BuildContext context) async {
    final email = emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      showInfoSnack(context, 'Please enter a valid email address.');
      return;
    }
    isLoading = true;
    update();
    try {
      await AuthService.forgotPassword(email);
      Get.toNamed(AppRoutes.forgotPasswordCode, arguments: {'email': email});
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
