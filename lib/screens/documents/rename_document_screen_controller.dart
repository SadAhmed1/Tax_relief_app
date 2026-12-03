import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/models/content_models.dart';
import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class RenameDocumentScreenController extends GetxController {
  final controller = TextEditingController(text: 'Salary_Certificate_2026');
  String? documentId;
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is DocumentModel) {
      documentId = args.id;
      controller.text = args.name.replaceAll(RegExp(r'\.pdf$', caseSensitive: false), '');
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }

  Future<void> save(BuildContext context) async {
    final name = controller.text.trim();
    if (name.isEmpty) {
      showInfoSnack(context, 'Please enter a file name.');
      return;
    }
    if (!SessionController.to.isLoggedIn ||
        documentId == null ||
        documentId!.startsWith('demo-')) {
      Get.back(result: name);
      return;
    }
    isLoading = true;
    update();
    try {
      await DocumentFaxService.renameDocument(documentId!, name: '$name.pdf');
      Get.back(result: true);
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
    controller.dispose();
    super.onClose();
  }
}
