import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/content_models.dart';
import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';

class DocumentsScreenController extends GetxController {
  int navIndex = 3;
  int tabIndex = 0;
  bool isLoading = false;

  List<DocumentModel> documents = const [
    DocumentModel(
      id: 'demo-1',
      name: 'Salary_Certificate.pdf',
      category: 'income',
      sizeLabel: '1.2 MB',
      dateLabel: '12:01 AM · May 10, 2024',
    ),
    DocumentModel(
      id: 'demo-2',
      name: 'Salary_Certificate.pdf',
      category: 'income',
      sizeLabel: '1.2 MB',
      dateLabel: '12:01 AM · May 10, 2024',
    ),
    DocumentModel(
      id: 'demo-3',
      name: 'Salary_Certificate.pdf',
      category: 'income',
      sizeLabel: '1.2 MB',
      dateLabel: '12:01 AM · May 10, 2024',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) {
      loadDocuments();
    }
  }

  Future<void> loadDocuments() async {
    isLoading = true;
    update();
    try {
      final list = await DocumentFaxService.listDocuments(recent: true);
      documents = list;
    } catch (_) {
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> deleteDoc(DocumentModel doc) async {
    documents = documents.where((d) => d.id != doc.id).toList();
    update();
    if (!doc.id.startsWith('demo-') && SessionController.to.isLoggedIn) {
      try {
        await DocumentFaxService.deleteDocument(doc.id);
      } catch (_) {}
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }
}
