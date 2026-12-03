import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/api_exception.dart';
import '../../data/models/chat_model.dart';
import '../../data/models/user_model.dart';
import '../../data/services/chat_service.dart';
import '../../data/session_controller.dart';
import '../../routes.dart';
import '../../widgets/feedback.dart';
import 'chat_remote_actions.dart';
import 'components/chat_message_bubbles.dart';

class ChatConversationScreenController extends GetxController {
  final String? initialMessage;

  ChatConversationScreenController({this.initialMessage});

  final controller = TextEditingController();
  final scrollController = ScrollController();
  final List<ChatMessage> messages = [];
  bool thinking = false;
  String? chatId;
  String? activeTool;
  Timer? _replyTimer;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    var prompt = initialMessage;
    if (args is Map) {
      if (args['chatId'] is String) chatId = args['chatId'] as String;
      if (args['tool'] is String) activeTool = args['tool'] as String;
      final p = args['initialPrompt'];
      if (p is String && p.isNotEmpty) prompt = p;
    }
    if (SessionController.to.isLoggedIn) {
      if (chatId != null && chatId!.isNotEmpty && !chatId!.startsWith('demo-')) {
        _loadExistingChat(chatId!);
        return;
      }
      if ((prompt != null && prompt.isNotEmpty) || activeTool != null) {
        if (prompt != null && prompt.isNotEmpty) messages.add(ChatMessage(sender: Sender.user, text: prompt));
        _startRemoteChat(message: prompt, tool: activeTool);
        return;
      }
    }
    if (prompt != null && prompt.isNotEmpty) {
      messages.add(ChatMessage(sender: Sender.user, text: prompt));
      thinking = true;
      _replyTimer = Timer(const Duration(milliseconds: 1100), _deliverReply);
      return;
    }
    messages.addAll(const [
      ChatMessage(sender: Sender.user, text: 'Can you explain how standard deductions and write-offs lower my taxable income?'),
      ChatMessage(
        sender: Sender.ai,
        text: 'Tax deductions directly reduce your **Adjusted Gross Income (AGI)**. If you make \$85,000 and claim the \$14,600 standard deduction, your taxable base drops to \$70,400, saving you thousands in higher tax brackets.',
        showStats: true,
      ),
      ChatMessage(sender: Sender.user, text: 'Give me a real-world example for mileage write-offs.'),
    ]);
    thinking = true;
    _replyTimer = Timer(const Duration(milliseconds: 1400), _deliverReply);
  }

  void _setMsgs(dynamic raw) {
    final list = raw is List ? raw : const [];
    if (list.isEmpty) return;
    messages
      ..clear()
      ..addAll(list.whereType<Map<String, dynamic>>().map(ChatMessageModel.fromJson).map(
          (m) => ChatMessage(sender: m.isUser ? Sender.user : Sender.ai, text: m.content)));
  }

  Future<void> _loadExistingChat(String id) async {
    thinking = true;
    update();
    try {
      final data = await ChatService.getChat(id);
      _setMsgs(data['messages']);
    } catch (_) {
    } finally {
      thinking = false;
      update();
      _scrollToBottom();
    }
  }

  Future<void> _startRemoteChat({String? message, String? tool}) async {
    thinking = true;
    update();
    try {
      final data = await ChatService.startChat(message: message, tool: tool);
      _applyUsage(data['usage']);
      if (data['chat'] is Map<String, dynamic>) chatId = (data['chat']['id'] ?? data['chat']['_id'])?.toString();
      _setMsgs(data['messages']);
    } on ApiException catch (e) {
      _handleChatError(e);
    } finally {
      thinking = false;
      update();
      _scrollToBottom();
    }
  }

  void _deliverReply() {
    if (isClosed) return;
    thinking = false;
    messages.add(const ChatMessage(
      sender: Sender.ai,
      text: 'For 2024 the IRS standard mileage rate is 67¢ per mile. If you drove 5,000 miles for work, that is a **\$3,350 deduction** you can claim on Schedule C — as long as you keep a mileage log.',
    ));
    update();
    _scrollToBottom();
  }

  Future<void> _sendRemote(String text) async {
    try {
      if (chatId == null || chatId!.isEmpty || chatId!.startsWith('demo-')) {
        await _startRemoteChat(message: text, tool: activeTool);
        return;
      }
      final data = await ChatService.sendMessage(chatId!, content: text);
      _applyUsage(data['usage']);
      final ai = data['assistantMessage'];
      if (ai is Map<String, dynamic>) {
        messages.add(ChatMessage(
            sender: Sender.ai, text: ChatMessageModel.fromJson(ai).content));
      }
    } on ApiException catch (e) {
      _handleChatError(e);
    } finally {
      thinking = false;
      update();
      _scrollToBottom();
    }
  }

  Future<void> send() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;
    controller.clear();
    messages.add(ChatMessage(sender: Sender.user, text: text));
    thinking = true;
    update();
    _scrollToBottom();
    if (SessionController.to.isLoggedIn) {
      await _sendRemote(text);
      return;
    }
    _replyTimer?.cancel();
    _replyTimer = Timer(const Duration(milliseconds: 1200), _deliverReply);
  }

  Future<void> retryAnswer(String msgId) async {
    if (chatId == null || !SessionController.to.isLoggedIn) return;
    thinking = true;
    update();
    final msg = await ChatRemoteActions.retry(chatId!, msgId, _handleChatError);
    if (msg != null) messages.add(msg);
    thinking = false;
    update();
  }

  Future<void> sendFeedback(String msgId, String? value) =>
      chatId == null ? Future.value() : ChatRemoteActions.feedback(chatId!, msgId, value);

  Future<void> rename(String title) =>
      chatId == null ? Future.value() : ChatRemoteActions.rename(chatId!, title);

  void _applyUsage(dynamic raw) {
    if (raw is Map<String, dynamic>) SessionController.to..usage = UsageInfo.fromJson(raw)..update();
  }

  void _handleChatError(ApiException e) {
    if (Get.context != null) showInfoSnack(Get.context!, e.message);
    if (e.isChatLimitReached || e.isPremiumRequired) Get.toNamed(AppRoutes.trialExpired);
  }

  void _scrollToBottom() => WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scrollController.hasClients) {
          scrollController.animateTo(scrollController.position.maxScrollExtent + 120, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
        }
      });

  @override
  void onClose() {
    _replyTimer?.cancel();
    controller.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
