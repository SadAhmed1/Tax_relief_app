import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/auth_service.dart';
import '../../data/session_controller.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';

class LoginScreenController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool obscurePassword = true;
  bool isLoading = false;

  void run(VoidCallback fn) {
    fn();
    update();
  }

  Future<void> login(BuildContext context) async {
    final email = emailController.text.trim();
    final password = passwordController.text;
    if (email.isEmpty || !email.contains('@')) {
      showInfoSnack(context, 'Please enter a valid email address.');
      return;
    }
    if (password.isEmpty) {
      showInfoSnack(context, 'Please enter your password.');
      return;
    }
    isLoading = true;
    update();
    try {
      final user = await AuthService.login(email: email, password: password);
      SessionController.to.setUser(user);
      Get.offAllNamed(AppRoutes.home);
      SessionController.to.refreshMe();
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
      if (e.isEmailNotVerified) {
        Get.toNamed(AppRoutes.verifyEmail, arguments: {'email': email});
      }
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
