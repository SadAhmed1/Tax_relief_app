import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class UploadDocumentScreenController extends GetxController {
  String category = 'Income Documents';
  String? selectedFilePath;
  String selectedFileName = 'W-2_2026.pdf';
  bool isLoading = false;

  static const _categoryKeys = {
    'Income Documents': 'income',
    'Tax Returns': 'returns',
    'Receipts': 'receipts',
    'Business Expenses': 'business',
    'Other Documents': 'other',
  };

  void run(VoidCallback fn) {
    fn();
    update();
  }

  Future<void> pickFile() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );
      if (files.isNotEmpty) {
        selectedFilePath = files.first.path;
        selectedFileName = files.first.name;
        update();
      }
    } catch (_) {}
  }

  Future<void> saveDocument(BuildContext context) async {
    if (!SessionController.to.isLoggedIn || selectedFilePath == null) {
      Get.back();
      return;
    }
    isLoading = true;
    update();
    try {
      await DocumentFaxService.uploadDocument(
        filePath: selectedFilePath!,
        name: selectedFileName,
        category: _categoryKeys[category] ?? 'other',
      );
      Get.back(result: true);
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    } finally {
      isLoading = false;
      update();
    }
  }
}
