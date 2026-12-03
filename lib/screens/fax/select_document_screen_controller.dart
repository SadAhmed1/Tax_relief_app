import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/content_models.dart';
import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';

class SelectDocumentScreenController extends GetxController {
  int tabIndex = 0;
  String query = '';
  String selectedCategory = 'All';
  int selectedIndex = 0;

  List<DocumentModel> docs = List.generate(
    7,
    (i) => DocumentModel(
      id: 'demo-${i + 1}',
      name: 'Salary_Certificate.pdf',
      category: 'Income',
      dateLabel: '12:01 AM · May 10, 2024',
    ),
  );

  List<DocumentModel> get filtered {
    final q = query.trim().toLowerCase();
    return docs.where((d) {
      if (tabIndex == 1 && d.category != 'irs-form') return false;
      if (q.isNotEmpty && !d.name.toLowerCase().contains(q)) return false;
      return true;
    }).toList();
  }

  DocumentModel? get chosen =>
      filtered.isEmpty ? null : filtered[selectedIndex.clamp(0, filtered.length - 1)];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) _loadDocs();
  }

  Future<void> _loadDocs() async {
    try {
      final list = await DocumentFaxService.listDocuments();
      if (list.isNotEmpty) {
        docs = list;
        selectedIndex = 0;
        update();
      }
    } catch (_) {}
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }
}
