import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/models/content_models.dart';
import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class IrsFormsScreenController extends GetxController {
  int filter = 0;
  String query = '';
  final Set<String> savedCodes = {'1040'};
  List<IrsFormModel> forms = _defaultForms;

  static const _categories = ['popular', 'individual', 'business', 'payments'];

  static const _defaultForms = [
    IrsFormModel(
      id: '1040',
      code: '1040',
      title: 'Form 1040',
      description: 'U.S. Individual Income Tax Return',
      category: 'PDF · 2 pages',
    ),
    IrsFormModel(
      id: 'W-4',
      code: 'W-4',
      title: 'Form W-4',
      description: "Employee's Withholding Certificate",
      category: 'PDF · 4 pages',
    ),
    IrsFormModel(
      id: 'W-9',
      code: 'W-9',
      title: 'Form W-9',
      description: 'Request for Taxpayer ID Number',
      category: 'PDF · 6 pages',
    ),
    IrsFormModel(
      id: '4868',
      code: '4868',
      title: 'Form 4868',
      description: 'Extension of Time to File',
      category: 'PDF · 4 pages',
    ),
    IrsFormModel(
      id: '9465',
      code: '9465',
      title: 'Form 9465',
      description: 'Installment Agreement Request',
      category: 'PDF · 3 pages',
    ),
    IrsFormModel(
      id: '1099-NEC',
      code: '1099-NEC',
      title: 'Form 1099-NEC',
      description: 'Nonemployee Compensation',
      category: 'PDF · 6 pages',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) {
      loadForms();
    }
  }

  Future<void> loadForms() async {
    try {
      final list = await DocumentFaxService.listForms(
        category: _categories[filter],
        search: query.trim(),
      );
      if (list.isNotEmpty) {
        forms = list;
        update();
      }
    } catch (_) {}
  }

  Future<void> saveForm(BuildContext context, IrsFormModel form) async {
    savedCodes.add(form.code);
    update();
    if (!SessionController.to.isLoggedIn) {
      showInfoSnack(context, '${form.title} saved to My Documents.');
      return;
    }
    try {
      await DocumentFaxService.saveFormToDocuments(form.id);
      if (!context.mounted) return;
      showInfoSnack(context, '${form.title} saved to My Documents.');
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }
}
