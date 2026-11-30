import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/sky_gradient_background.dart';
import 'ai_chat_widgets.dart';
import 'chat_conversation_screen_controller.dart';
import 'components/chat_message_bubbles.dart';
import 'components/new_chat_sheets.dart';

class ChatConversationScreen extends StatelessWidget {
  final String? initialMessage;

  const ChatConversationScreen({super.key, this.initialMessage});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatConversationScreenController>(
      init: ChatConversationScreenController(initialMessage: initialMessage),
      tag: initialMessage ?? 'default',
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
                      icon: Icons.arrow_back_rounded,
                      iconColor: const Color(0xFF111827),
                      onTap: () => Get.back(),
                    ),
                    center: const AppLogo(width: 123, height: 41),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AiCircleButton(
                          icon: Icons.vertical_split_outlined,
                          size: 40,
                          iconColor: const Color(0xFF9CA3AF),
                          onTap: () => Get.toNamed(AppRoutes.chatHistory),
                        ),
                        const SizedBox(width: 8),
                        AiCircleButton(
                          icon: Icons.add_circle_outline_rounded,
                          size: 40,
                          iconColor: const Color(0xFF9CA3AF),
                          onTap: () => Get.toNamed(AppRoutes.newChat),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: c.scrollController,
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
                      itemCount: c.messages.length + (c.thinking ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index >= c.messages.length) {
                          return const ThinkingBubble();
                        }
                        return MessageTile(message: c.messages[index]);
                      },
                    ),
                  ),
                  ChatComposer(
                    controller: c.controller,
                    onSend: c.send,
                    onMic: () => showVoiceInputSheet(context),
                    onAttach: () => showAttachSheet(context),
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
