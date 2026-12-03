import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/user_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class DownloadDataScreenController extends GetxController {
  bool documents = true;
  bool chats = true;
  bool profile = true;
  bool isLoading = false;

  Future<void> requestExport(BuildContext context) async {
    if (!SessionController.to.isLoggedIn) {
      showInfoSnack(
        context,
        'We’ll email you a secure link when your data is ready.',
      );
      return;
    }
    isLoading = true;
    update();
    try {
      final msg = await UserService.exportMyData();
      if (!context.mounted) return;
      showInfoSnack(
        context,
        msg.isNotEmpty
            ? msg
            : 'We’ll email you a secure link within 24 hours.',
      );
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
}
