import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import 'ai_chat_widgets.dart';
import 'chat_history_screen_controller.dart';
import 'components/chat_history_controls.dart';
import 'components/chat_history_widgets.dart';
import 'components/delete_chat_dialogs.dart';
import 'new_chat_screen.dart';

class ChatHistoryScreen extends StatelessWidget {
  final bool empty;

  const ChatHistoryScreen({super.key, this.empty = false});

  static const _filters = ['All', 'Today', 'This Week', 'This Month'];

  Future<void> _confirmDelete(
    BuildContext context,
    ChatHistoryScreenController c,
    Conversation conversation,
  ) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      barrierColor: const Color(0xFF1F2937).withValues(alpha: 0.45),
      builder: (context) => DeleteChatDialog(title: conversation.title),
    );
    if (shouldDelete == true) {
      await c.deleteConversation(conversation);
    }
  }

  Future<void> _confirmDeleteAll(
    BuildContext context,
    ChatHistoryScreenController c,
  ) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      barrierColor: const Color(0xFF1F2937).withValues(alpha: 0.45),
      builder: (context) => const DeleteAllChatsDialog(),
    );
    if (shouldDelete == true) {
      await c.deleteOlder();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatHistoryScreenController>(
      init: ChatHistoryScreenController(empty: empty),
      tag: empty ? 'empty' : 'full',
      builder: (c) {
        final visible = c.visible;
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Row(
                      children: [
                        CircularBackButton(
                          backgroundColor:
                              Colors.white.withValues(alpha: 0.75),
                          iconColor: const Color(0xFF111827),
                          onPressed: () => Get.back(),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          'Chat History',
                          style: pjs(
                            size: 22,
                            weight: FontWeight.w700,
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (c.conversations.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: HistorySearchField(
                        controller: c.searchController,
                        onChanged: (_) => c.update(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    HistoryFilterChips(
                      labels: _filters,
                      selected: c.filterIndex,
                      onSelected: (i) {
                        c.run(() => c.filterIndex = i);
                        c.loadChats();
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                  Expanded(
                    child: visible.isEmpty
                        ? EmptyHistory(
                            onStartChat: () =>
                                Get.to(() => const NewChatScreen()),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
                            itemCount: visible.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final conversation = visible[index];
                              return ConversationTile(
                                conversation: conversation,
                                onTap: () => Get.toNamed(
                                  AppRoutes.chat,
                                  arguments: {
                                    if (conversation.id != null)
                                      'chatId': conversation.id,
                                    'title': conversation.title,
                                  },
                                ),
                                onLongPress: () =>
                                    _confirmDelete(context, c, conversation),
                              );
                            },
                          ),
                  ),
                  if (visible.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 4, 18, 14),
                      child: DeleteOlderChatsTile(
                        onTap: () => _confirmDeleteAll(context, c),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
