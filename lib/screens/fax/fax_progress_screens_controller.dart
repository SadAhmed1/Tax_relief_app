import 'dart:async';

import 'package:get/get.dart';

import '../../routes.dart';

class SendingFaxScreenController extends GetxController {
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer(const Duration(milliseconds: 1800), () {
      if (Get.currentRoute != AppRoutes.sendingFax &&
          Get.currentRoute.isNotEmpty) {
        return;
      }
      Get.offNamed(AppRoutes.faxSent);
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
