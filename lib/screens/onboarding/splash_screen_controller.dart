import 'dart:async';

import 'package:get/get.dart';

import '../../data/session_controller.dart';
import '../../routes.dart';

class SplashScreenController extends GetxController {
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer(const Duration(seconds: 2), goToNext);
  }

  Future<void> goToNext() async {
    _timer?.cancel();
    _timer = null;
    if (Get.currentRoute != AppRoutes.splash && Get.currentRoute.isNotEmpty) {
      return;
    }
    final session = SessionController.to;
    if (session.isLoggedIn) {
      await session.refreshMe();
      if (session.isLoggedIn) {
        Get.offAllNamed(AppRoutes.home);
      } else if (Get.currentRoute != AppRoutes.login) {
        Get.offNamed(AppRoutes.welcome);
      }
    } else {
      Get.offNamed(AppRoutes.welcome);
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
