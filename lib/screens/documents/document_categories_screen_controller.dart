import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';

class DocumentCategoriesScreenController extends GetxController {
  String query = '';
  List<String> serverCategories = const [];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      serverCategories = await DocumentFaxService.documentCategories();
      update();
    } catch (_) {}
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }
}
