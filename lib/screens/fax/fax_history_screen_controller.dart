import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/models/content_models.dart';
import '../../data/services/document_fax_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class FaxHistoryScreenController extends GetxController {
  FaxHistoryScreenController({this.empty = false})
      : faxes = empty ? [] : List.of(_seed);

  static const _seed = [
    FaxModel(
      id: 'demo-1',
      documentName: 'Form 4868',
      recipientName: 'To IRS – Austin Center',
      faxNumber: '+1 (800) 829-1040',
      dateLabel: 'Today · 9:14 AM',
      status: 'failed',
    ),
    FaxModel(
      id: 'demo-2',
      documentName: 'Form 1040',
      recipientName: 'To IRS – Kansas City',
      faxNumber: '+1 (855) 215-1627',
      dateLabel: 'Today · 8:02 AM',
      status: 'sending',
    ),
    FaxModel(
      id: 'demo-3',
      documentName: 'W-9 Request',
      recipientName: 'To Brightside Accounting',
      faxNumber: '+1 (555) 013-4477',
      dateLabel: 'Yesterday · 4:40 PM',
      status: 'delivered',
    ),
    FaxModel(
      id: 'demo-4',
      documentName: 'Form 9465',
      recipientName: 'To IRS – Fresno',
      faxNumber: '+1 (800) 829-1040',
      dateLabel: 'Nov 18 · 11:05 AM',
      status: 'delivered',
    ),
    FaxModel(
      id: 'demo-5',
      documentName: 'Medical receipts.pdf',
      recipientName: 'To Dr. Patel Clinic',
      faxNumber: '+1 (916) 845-6500',
      dateLabel: 'Nov 12 · 2:30 PM',
      status: 'delivered',
    ),
  ];

  static const _statuses = ['all', 'sending', 'delivered', 'failed'];

  final bool empty;
  int filterIndex = 0;
  List<FaxModel> faxes;

  @override
  void onInit() {
    super.onInit();
    if (!empty && SessionController.to.isLoggedIn) {
      loadFaxes();
    }
  }

  Future<void> loadFaxes() async {
    try {
      final list = await DocumentFaxService.listFaxes(
        status: _statuses[filterIndex],
      );
      faxes = list;
      update();
    } catch (_) {}
  }

  List<FaxModel> get visible {
    if (filterIndex == 0) return faxes;
    final target = _statuses[filterIndex];
    return faxes.where((f) => f.status.toLowerCase() == target).toList();
  }

  Future<void> retryFax(BuildContext context, FaxModel fax) async {
    if (fax.id.startsWith('demo-') || !SessionController.to.isLoggedIn) {
      showInfoSnack(context, 'Retrying fax ${fax.documentName}…');
      return;
    }
    try {
      await DocumentFaxService.retryFax(fax.id);
      if (!context.mounted) return;
      showInfoSnack(context, 'Retry queued for ${fax.documentName}.');
      await loadFaxes();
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
