import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/content_models.dart';
import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';

class NearbyOfficesScreenController extends GetxController {
  int selected = 0;
  List<TaxOfficeModel> offices = const [];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) {
      loadOffices();
    }
  }

  Future<void> loadOffices() async {
    try {
      final list = await ContentService.nearbyOffices();
      if (list.isNotEmpty) {
        offices = list;
        update();
      }
    } catch (_) {}
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }
}
