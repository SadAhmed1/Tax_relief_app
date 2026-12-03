import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/auth_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class ChangePasswordScreenController extends GetxController {
  final current = TextEditingController();
  final next = TextEditingController();
  final confirm = TextEditingController();
  bool obscure = true;
  bool isLoading = false;

  Future<void> updatePassword(BuildContext context) async {
    if (current.text.isEmpty || next.text.length < 6) {
      showInfoSnack(context, 'Enter current password and a new 6+ char password.');
      return;
    }
    if (next.text != confirm.text) {
      showInfoSnack(context, 'New passwords do not match.');
      return;
    }
    if (!SessionController.to.isLoggedIn) {
      Get.back();
      return;
    }
    isLoading = true;
    update();
    try {
      await AuthService.changePassword(
        currentPassword: current.text,
        newPassword: next.text,
      );
      if (!context.mounted) return;
      showInfoSnack(context, 'Password updated.');
      Get.back();
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    } finally {
      isLoading = false;
      update();
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }

  @override
  void onClose() {
    current.dispose();
    next.dispose();
    confirm.dispose();
    super.onClose();
  }
}
