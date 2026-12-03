import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/services/chat_service.dart';
import '../../data/session_controller.dart';
import 'components/chat_history_widgets.dart';

class ChatHistoryScreenController extends GetxController {
  final bool empty;

  ChatHistoryScreenController({this.empty = false});

  final searchController = TextEditingController();
  int filterIndex = 0;
  bool isLoading = false;
  late List<Conversation> conversations;

  static const _ranges = ['all', 'today', 'week', 'month'];

  @override
  void onInit() {
    super.onInit();
    conversations = empty
        ? []
        : List.generate(
            9,
            (i) => Conversation(
              title: i == 1 ? 'Home office deduction' : 'Income Tax Calculation',
              subtitle: i == 1
                  ? 'You can deduct a portion of…'
                  : 'Here’s how to calculate your income tax..',
              time: i == 1 ? '2 h' : '26 minutes',
            ),
          );
    if (!empty && SessionController.to.isLoggedIn) {
      loadChats();
    }
  }

  Future<void> loadChats() async {
    isLoading = true;
    update();
    try {
      final list = await ChatService.listChats(
        range: _ranges[filterIndex],
        search: searchController.text.trim(),
      );
      conversations = list
          .map((c) => Conversation(
                id: c.id,
                title: c.title,
                subtitle: c.preview,
                time: c.timeLabel,
              ))
          .toList();
    } catch (_) {
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> deleteConversation(Conversation conv) async {
    conversations.remove(conv);
    update();
    if (conv.id != null && SessionController.to.isLoggedIn) {
      try {
        await ChatService.deleteChat(conv.id!);
      } catch (_) {}
    }
  }

  Future<void> deleteOlder() async {
    conversations.clear();
    update();
    if (SessionController.to.isLoggedIn) {
      try {
        await ChatService.deleteOlderPreview();
        await ChatService.deleteOlderChats(30);
      } catch (_) {}
    }
  }

  List<Conversation> get visible {
    final q = searchController.text.trim().toLowerCase();
    if (q.isEmpty) return conversations;
    return conversations
        .where((c) => c.title.toLowerCase().contains(q))
        .toList();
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
