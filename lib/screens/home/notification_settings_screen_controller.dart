import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/services/user_service.dart';
import '../../data/session_controller.dart';

class NotificationSettingsScreenController extends GetxController {
  bool faxUpdates = true;
  bool subscriptionBilling = true;
  bool taxDeadlines = true;
  bool newArticles = false;
  bool appUpdates = false;
  bool marketingEmails = true;

  void run(VoidCallback fn) {
    fn();
    update();
    _sync();
  }

  Future<void> _sync() async {
    if (!SessionController.to.isLoggedIn) return;
    try {
      await UserService.updateNotificationSettings(
        fax: faxUpdates,
        billing: subscriptionBilling,
        deadlines: taxDeadlines,
        articles: newArticles,
        appUpdates: appUpdates,
      );
      await UserService.updatePrivacy(
        saveChatHistory: true,
        usageAnalytics: true,
        marketingEmails: marketingEmails,
      );
    } catch (_) {}
  }
}
