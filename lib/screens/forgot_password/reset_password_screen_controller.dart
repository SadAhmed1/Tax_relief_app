import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/auth_service.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';

class ResetPasswordScreenController extends GetxController {
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool isLoading = false;
  late final String resetToken;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    resetToken = args is Map && args['resetToken'] is String
        ? args['resetToken'] as String
        : '';
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }

  Future<void> saveChanges(BuildContext context) async {
    final pwd = passwordController.text;
    final confirm = confirmPasswordController.text;
    if (pwd.length < 6) {
      showInfoSnack(context, 'Password must be at least 6 characters.');
      return;
    }
    if (pwd != confirm) {
      showInfoSnack(context, 'Passwords do not match.');
      return;
    }
    isLoading = true;
    update();
    try {
      await AuthService.resetPassword(resetToken: resetToken, password: pwd);
      Get.offNamed(AppRoutes.passwordChanged);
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
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
