import 'package:get/get.dart';

import '../../data/models/content_models.dart';
import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';

class PdfFilesScreenController extends GetxController {
  final String categoryTitle;
  String query = '';
  bool isLoading = false;

  PdfFilesScreenController(this.categoryTitle);

  List<DocumentModel> files = List.generate(
    5,
    (i) => DocumentModel(
      id: 'demo-${i + 1}',
      name: 'Salary_Certificate.pdf',
      category: 'income',
      dateLabel: '12:01 AM · May 10, 2024',
    ),
  );

  List<DocumentModel> get filtered {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return files;
    return files.where((f) => f.name.toLowerCase().contains(q)).toList();
  }

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) loadFiles();
  }

  Future<void> loadFiles() async {
    isLoading = true;
    update();
    try {
      final list = await DocumentFaxService.listDocuments(
        category: categoryTitle == 'All Documents' ? null : categoryTitle,
        search: query.trim().isEmpty ? null : query.trim(),
      );
      if (list.isNotEmpty) files = list;
    } catch (_) {
    } finally {
      isLoading = false;
      update();
    }
  }

  void setQuery(String v) {
    query = v;
    update();
  }

  Future<void> deleteDoc(DocumentModel doc) async {
    files = files.where((d) => d.id != doc.id).toList();
    update();
    if (!doc.id.startsWith('demo-') && SessionController.to.isLoggedIn) {
      try {
        await DocumentFaxService.deleteDocument(doc.id);
      } catch (_) {}
    }
  }
}
