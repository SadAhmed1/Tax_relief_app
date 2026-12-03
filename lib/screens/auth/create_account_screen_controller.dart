import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/auth_service.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';

class CreateAccountScreenController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  bool isLoading = false;
  String selectedCountryCode = '+1';

  void run(VoidCallback fn) {
    fn();
    update();
  }

  Future<void> register(BuildContext context) async {
    final fullName = nameController.text.trim();
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final password = passwordController.text;
    final confirm = confirmPasswordController.text;

    if (fullName.isEmpty) {
      showInfoSnack(context, 'Please enter your full name.');
      return;
    }
    if (email.isEmpty || !email.contains('@')) {
      showInfoSnack(context, 'Please enter a valid email address.');
      return;
    }
    if (password.length < 6) {
      showInfoSnack(context, 'Password must be at least 6 characters.');
      return;
    }
    if (password != confirm) {
      showInfoSnack(context, 'Passwords do not match.');
      return;
    }

    isLoading = true;
    update();
    try {
      await AuthService.register(
        fullName: fullName,
        email: email,
        phoneCode: selectedCountryCode,
        phone: phone,
        password: password,
      );
      Get.toNamed(AppRoutes.verifyEmail, arguments: {'email': email});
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
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
