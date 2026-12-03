import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';

class ContactSupportScreenController extends GetxController {
  String topic = 'Fax not delivered';
  final email = TextEditingController(text: 'keira@example.com');
  final message = TextEditingController(
    text:
        'I sent Form 4868 to the IRS fax number yesterday but it still shows Sending. Can you check?',
  );
  String? screenshotPath;
  bool isLoading = false;

  static const _topicKeys = {
    'Fax not delivered': 'fax',
    'Billing & subscription': 'billing',
    'Documents & PDF editor': 'documents',
    'General question': 'general',
  };

  @override
  void onInit() {
    super.onInit();
    final u = SessionController.to.user;
    if (u != null && u.email.isNotEmpty) {
      email.text = u.email;
    }
  }

  Future<void> pickScreenshot() async {
    try {
      final files = await FilePicker.pickFiles(type: FileType.image);
      if (files.isNotEmpty) {
        screenshotPath = files.first.path;
        update();
      }
    } catch (_) {}
  }

  Future<void> submit(BuildContext context) async {
    if (email.text.trim().isEmpty || message.text.trim().isEmpty) {
      showInfoSnack(context, 'Please enter your email and message.');
      return;
    }
    if (!SessionController.to.isLoggedIn) {
      Get.toNamed(AppRoutes.contactSent, arguments: {'number': 'TR-20481'});
      return;
    }
    isLoading = true;
    update();
    try {
      final ticket = await ContentService.createSupportTicket(
        topic: _topicKeys[topic] ?? 'general',
        email: email.text.trim(),
        message: message.text.trim(),
        screenshotPath: screenshotPath,
      );
      Get.toNamed(AppRoutes.contactSent, arguments: {'number': ticket});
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
    email.dispose();
    message.dispose();
    super.onClose();
  }
}
