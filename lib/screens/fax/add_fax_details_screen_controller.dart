import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/models/content_models.dart';
import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';

class AddFaxDetailsScreenController extends GetxController {
  final name = TextEditingController();
  final number = TextEditingController();
  final subject = TextEditingController();
  String documentId = 'demo-doc';
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is DocumentModel) {
      documentId = args.id;
    } else if (args is Map && args['documentId'] is String) {
      documentId = args['documentId'] as String;
    }
  }

  Future<void> submitFax(BuildContext context) async {
    final recipient = name.text.trim();
    final fax = number.text.trim();
    if (recipient.isEmpty || fax.isEmpty) {
      showInfoSnack(context, 'Please enter recipient name and fax number.');
      return;
    }
    final normalized = _normalizeFax(fax);
    if (!SessionController.to.isLoggedIn || documentId.startsWith('demo-')) {
      Get.toNamed(AppRoutes.sendingFax, arguments: {
        'recipient': recipient,
        'faxNumber': normalized,
      });
      return;
    }
    isLoading = true;
    update();
    try {
      await DocumentFaxService.sendFax(
        documentId: documentId,
        recipientName: recipient,
        faxNumber: normalized,
        note: subject.text.trim(),
      );
      Get.toNamed(AppRoutes.sendingFax, arguments: {
        'recipient': recipient,
        'faxNumber': normalized,
      });
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
      if (e.isPremiumRequired) Get.toNamed(AppRoutes.trialExpired);
    } finally {
      isLoading = false;
      update();
    }
  }

  String _normalizeFax(String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 10) return '+1$digits';
    if (digits.isNotEmpty) return '+$digits';
    return raw;
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }

  @override
  void onClose() {
    name.dispose();
    number.dispose();
    subject.dispose();
    super.onClose();
  }
}
