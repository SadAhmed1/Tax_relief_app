import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';

class HelpFaqScreenController extends GetxController {
  int openIndex = 1;
  int selectedFilter = 0;
  final searchController = TextEditingController();

  List<(String, String, String)> faqs = const [
    (
      'Is TaxRelief gpt. a replacement for a tax professional?',
      'TaxRelief gpt. provides general guidance and tools, not formal legal or CPA advice.',
      'IRS',
    ),
    (
      'How long is the free trial?',
      'New accounts get one 24-hour free trial with premium features. After it ends you can subscribe monthly or yearly.',
      'Subscription',
    ),
    (
      'How do I cancel my subscription?',
      'You can cancel anytime from Profile -> Subscription -> Manage Plan.',
      'Subscription',
    ),
    (
      'Can I pay the IRS inside the app?',
      'You can open official IRS Direct Pay and payment portals from Tax Services.',
      'IRS',
    ),
    (
      'How do I know my fax was delivered?',
      'Check Fax History for live status updates (Sending, Delivered, or Failed).',
      'Fax',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) {
      loadFaqs();
    }
  }

  Future<void> loadFaqs() async {
    try {
      final list = await ContentService.listFaqs();
      if (list.isNotEmpty) {
        faqs = list.map((f) => (f.question, f.answer, f.category)).toList();
        update();
      }
    } catch (_) {}
  }

  void run(VoidCallback fn) {
    fn();
    update();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
