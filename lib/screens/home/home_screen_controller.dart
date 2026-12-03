import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/chat_model.dart';
import '../../data/models/content_models.dart';
import '../../data/models/user_model.dart';
import '../../data/services/user_service.dart';
import '../../data/session_controller.dart';
import '../../routes.dart';

class HomeScreenController extends GetxController {
  int navIndex = 0;
  int resourceFilterIndex = 0;
  final ScrollController scrollController = ScrollController();
  final TextEditingController questionController = TextEditingController();
  bool isLoading = false;

  List<String> suggestions = const [
    'How can I reduce my income tax?',
    'Tax deduction?',
  ];

  List<ChatSummary> recentChats = const [
    ChatSummary(
      id: 'demo-1',
      title: 'Income Tax Calculation',
      preview: "Here's how to calculate your income tax..",
      timeLabel: '26 minutes',
    ),
    ChatSummary(
      id: 'demo-2',
      title: 'Income Tax Calculation',
      preview: "Here's how to calculate your income tax..",
      timeLabel: '26 minutes',
    ),
  ];

  List<ArticleModel> articles = const [
    ArticleModel(
      id: 'demo-a1',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      readTime: 'Tax Deductions · 7 min read',
    ),
    ArticleModel(
      id: 'demo-a2',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      readTime: 'Tax Deductions · 7 min read',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) {
      loadHome();
    }
  }

  Future<void> loadHome() async {
    isLoading = true;
    update();
    try {
      final data = await UserService.getHome();
      final s = SessionController.to;
      final subRaw = data['subscription'] ?? data['planBanner'];
      if (subRaw is Map<String, dynamic>) {
        s.subscription = SubscriptionInfo.fromJson(subRaw);
      }
      if (data['usage'] is Map<String, dynamic>) {
        s.usage = UsageInfo.fromJson(data['usage'] as Map<String, dynamic>);
      }
      if (data['unreadNotifications'] is int) {
        s.unreadNotifications = data['unreadNotifications'] as int;
      }
      if (data['recentChats'] is List && (data['recentChats'] as List).isNotEmpty) {
        recentChats = (data['recentChats'] as List)
            .whereType<Map<String, dynamic>>()
            .map(ChatSummary.fromJson)
            .toList();
      }
      if (data['articles'] is List && (data['articles'] as List).isNotEmpty) {
        articles = (data['articles'] as List)
            .whereType<Map<String, dynamic>>()
            .map(ArticleModel.fromJson)
            .toList();
      }
      final rawSug = data['suggestions'] is Map<String, dynamic>
          ? (data['suggestions'] as Map<String, dynamic>)['questions']
          : data['suggestions'];
      if (rawSug is List && rawSug.isNotEmpty) {
        suggestions = rawSug
            .map((e) => e is Map<String, dynamic>
                ? (e['text'] ?? e['title'] ?? '').toString()
                : e.toString())
            .where((e) => e.isNotEmpty)
            .toList();
      }
      s.update();
    } catch (_) {
    } finally {
      isLoading = false;
      update();
    }
  }

  void openAiChat([String? prompt]) {
    final text = prompt ?? questionController.text.trim();
    if (text.isNotEmpty) {
      questionController.clear();
    }
    if (!SessionController.to.aiDisclaimerAccepted) {
      Get.toNamed(AppRoutes.aiDisclaimer, arguments: {'initialPrompt': text});
      return;
    }
    if (text.isNotEmpty) {
      Get.toNamed(AppRoutes.chat, arguments: {'initialPrompt': text});
    } else {
      Get.toNamed(AppRoutes.aiChat);
    }
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }

  @override
  void onClose() {
    scrollController.dispose();
    questionController.dispose();
    super.onClose();
  }
}
