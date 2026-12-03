import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/models/user_model.dart';
import '../../data/services/user_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class SubscriptionDetailsController extends GetxController {
  SubscriptionInfo info = const SubscriptionInfo();
  bool isBusy = false;

  @override
  void onInit() {
    super.onInit();
    info = SessionController.to.subscription;
    if (SessionController.to.isLoggedIn) loadSubscription();
  }

  Future<void> loadSubscription() async {
    try {
      info = await UserService.getSubscription();
      SessionController.to
        ..subscription = info
        ..update();
      update();
    } catch (_) {}
  }

  Future<void> cancel(BuildContext context) async {
    isBusy = true;
    update();
    try {
      await UserService.cancelPlan();
      await SessionController.to.refreshMe();
      info = SessionController.to.subscription;
      if (!context.mounted) return;
      showInfoSnack(context, 'Subscription cancelled.');
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    } finally {
      isBusy = false;
      update();
    }
  }

  Future<void> restore(BuildContext context) async {
    try {
      await UserService.restorePurchases();
      await SessionController.to.refreshMe();
      info = SessionController.to.subscription;
      update();
      if (!context.mounted) return;
      showInfoSnack(context, 'Purchases restored.');
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    }
  }
}
