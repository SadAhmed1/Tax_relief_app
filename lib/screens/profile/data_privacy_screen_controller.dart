import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/services/user_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/feedback.dart';

class DataPrivacyScreenController extends GetxController {
  bool saveChatHistory = true;
  bool usageAnalytics = false;
  bool marketingEmails = true;

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) _loadPrivacy();
  }

  Future<void> _loadPrivacy() async {
    try {
      final data = await UserService.getMe();
      final p = data['privacy'] is Map<String, dynamic>
          ? data['privacy'] as Map<String, dynamic>
          : data;
      if (p['saveChatHistory'] is bool) {
        saveChatHistory = p['saveChatHistory'] as bool;
      }
      if (p['usageAnalytics'] is bool) {
        usageAnalytics = p['usageAnalytics'] as bool;
      }
      if (p['marketingEmails'] is bool) {
        marketingEmails = p['marketingEmails'] as bool;
      }
      update();
    } catch (_) {}
  }

  Future<void> toggle(VoidCallback apply) async {
    apply();
    update();
    if (!SessionController.to.isLoggedIn) return;
    try {
      await UserService.updatePrivacy(
        saveChatHistory: saveChatHistory,
        usageAnalytics: usageAnalytics,
        marketingEmails: marketingEmails,
      );
      await SessionController.to.refreshMe();
    } on ApiException catch (e) {
      _notify(e.message);
    }
  }

  Future<void> deleteAllChats(BuildContext context) async {
    if (SessionController.to.isLoggedIn) {
      try {
        await UserService.deleteAllChats();
      } on ApiException catch (e) {
        _notify(e.message);
        return;
      }
    }
    _notify('All chat history deleted.');
  }

  Future<void> deleteAllDocuments(BuildContext context) async {
    if (SessionController.to.isLoggedIn) {
      try {
        await UserService.deleteAllDocuments();
      } on ApiException catch (e) {
        _notify(e.message);
        return;
      }
    }
    _notify('All uploaded documents deleted.');
  }

  void _notify(String msg) {
    final ctx = Get.context;
    if (ctx != null) showInfoSnack(ctx, msg);
  }
}
