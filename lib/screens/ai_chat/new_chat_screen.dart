import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_logo.dart';
import '../../widgets/sky_gradient_background.dart';
import 'ai_chat_widgets.dart';
import 'chat_conversation_screen.dart';
import 'chat_history_screen.dart';
import 'components/new_chat_sheets.dart';
import 'new_chat_screen_controller.dart';

class NewChatScreen extends StatelessWidget {
  const NewChatScreen({super.key});

  void _startChat(NewChatScreenController c, [String? message]) {
    final text = (message ?? c.controller.text).trim();
    Get.to(() => ChatConversationScreen(initialMessage: text));
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NewChatScreenController>(
      init: NewChatScreenController(),
      builder: (c) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          body: SkyGradientBackground(
            child: SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  AiChatHeader(
                    leading: AiCircleButton(
                      icon: Icons.close_rounded,
                      onTap: () => Get.back(),
                    ),
                    center: const AppLogo(width: 123, height: 41),
                    trailing: AiCircleButton(
                      icon: Icons.history_rounded,
                      onTap: () => Get.to(() => const ChatHistoryScreen()),
                    ),
                  ),
                  const SizedBox(height: 54),
                  Text(
                    'Hi, Kazuto! ✨',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 20,
                      weight: FontWeight.w600,
                      color: Colors.black,
                      height: 30 / 20,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'How can I assist you?',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 23,
                      weight: FontWeight.w700,
                      color: Colors.black,
                      height: 34 / 23,
                      letterSpacing: -0.575,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Your smart financial assistant is ready',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: const Color(0xFF979797),
                      height: 19 / 12.5,
                      letterSpacing: 0.313,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 38,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      children: [
                        PromptChip(
                          icon: Icons.search_rounded,
                          text: 'How can I reduce my income tax?',
                          onTap: () => _startChat(
                            c,
                            'How can I reduce my income tax?',
                          ),
                        ),
                        const SizedBox(width: 8),
                        PromptChip(
                          icon: Icons.auto_awesome,
                          iconColor: const Color(0xFFF59E0B),
                          text: 'Tax deduction?',
                          onTap: () => _startChat(c, 'Tax deduction?'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  ChatComposer(
                    controller: c.controller,
                    onSend: () => _startChat(c),
                    onMic: () => _showVoiceSheet(context),
                    onAttach: () => _showAttachSheet(context),
                    showAttach: false,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

void _showVoiceSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const VoiceInputSheet(),
  );
}

void _showAttachSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const AttachSheet(),
  );
}
