import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class PdfEditorScreenController extends GetxController {
  int tool = 0;
  bool isSaving = false;
  String? documentId;
  String fileName = 'edited_document.pdf';

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map) {
      if (args['documentId'] is String) documentId = args['documentId'] as String;
      if (args['title'] is String) fileName = args['title'] as String;
    }
  }

  Future<void> saveCopy(BuildContext context) async {
    if (!SessionController.to.isLoggedIn ||
        documentId == null ||
        documentId!.startsWith('demo-')) {
      Get.back();
      return;
    }
    isSaving = true;
    update();
    try {
      final bytes = utf8.encode('%PDF-1.4\n%%Annotated\n%%EOF');
      await DocumentFaxService.replaceEditedPdf(
        documentId!,
        bytes: bytes,
        filename: fileName,
        asCopy: true,
      );
      if (!context.mounted) return;
      showInfoSnack(context, 'Edited copy saved.');
      Get.back();
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    } finally {
      isSaving = false;
      update();
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }
}
