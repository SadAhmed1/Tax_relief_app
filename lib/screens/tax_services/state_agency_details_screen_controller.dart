import 'package:get/get.dart';

import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';
import 'state_agency_screens_controller.dart';

class StateAgencyDetailsController extends GetxController {
  late StateItem info;

  StateAgencyDetailsController(String stateName) {
    final ctrl = Get.isRegistered<StateAgencySelectScreenController>()
        ? Get.find<StateAgencySelectScreenController>()
        : null;
    info = ctrl?.states.firstWhere(
          (s) => s.name == stateName,
          orElse: () => StateAgencySelectScreenController.lookup(stateName),
        ) ??
        StateAgencySelectScreenController.lookup(stateName);
  }

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) _loadDetail();
  }

  Future<void> _loadDetail() async {
    try {
      final data = await ContentService.getStateDetail(info.code);
      final agency = data['agency'];
      if (agency is Map<String, dynamic>) {
        info = StateItem(
          code: (data['code'] ?? info.code).toString(),
          name: (data['name'] ?? info.name).toString(),
          agency: (agency['name'] ?? info.agency).toString(),
          subtitle: (agency['subtitle'] ?? info.subtitle).toString(),
          phone: (agency['phone'] ?? info.phone).toString(),
          website: (agency['website'] ?? info.website).toString(),
          address: (agency['address'] ?? info.address).toString(),
          hours: (agency['hours'] ?? info.hours).toString(),
        );
        update();
      }
    } catch (_) {}
  }
}
