import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/models/chat_model.dart';
import '../../data/services/user_service.dart';
import '../../data/session_controller.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';

class SubscriptionScreenController extends GetxController {
  int tabIndex = 0;
  int selectedPlan = 1;
  bool isLoading = false;
  List<PlanModel> plans = const [];

  @override
  void onInit() {
    super.onInit();
    _loadPlans();
  }

  Future<void> _loadPlans() async {
    try {
      final fetched = await UserService.listPlans();
      if (fetched.isNotEmpty) {
        plans = fetched;
        update();
      }
    } catch (_) {}
  }

  Future<void> subscribe(BuildContext context) async {
    final planKey = tabIndex == 1 ? 'annual' : 'monthly';
    if (!SessionController.to.isLoggedIn) {
      Get.toNamed(AppRoutes.purchaseSuccess);
      return;
    }
    isLoading = true;
    update();
    try {
      await UserService.activatePlan(planKey);
      await SessionController.to.refreshMe();
      Get.toNamed(AppRoutes.purchaseSuccess);
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    } finally {
      isLoading = false;
      update();
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }
}

class TrialExpiredScreenController extends GetxController {
  bool annual = false;
  int selectedPlan = 0;
  bool isLoading = false;

  Future<void> subscribe(BuildContext context) async {
    final planKey = (annual || selectedPlan == 1) ? 'annual' : 'monthly';
    if (!SessionController.to.isLoggedIn) {
      Get.toNamed(AppRoutes.purchaseSuccess);
      return;
    }
    isLoading = true;
    update();
    try {
      await UserService.activatePlan(planKey);
      await SessionController.to.refreshMe();
      Get.toNamed(AppRoutes.purchaseSuccess);
    } on ApiException catch (e) {
      if (!context.mounted) return;
      showInfoSnack(context, e.message);
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> restore(BuildContext context) async {
    try {
      await UserService.restorePurchases();
      await SessionController.to.refreshMe();
      if (!context.mounted) return;
      showInfoSnack(context, 'Purchases restored.');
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
