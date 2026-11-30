import 'package:flutter/material.dart';

import 'ai_confirm_dialog.dart';

class DeleteChatDialog extends StatelessWidget {
  final String title;

  const DeleteChatDialog({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AiConfirmDialog(
      title: 'Delete this chat?',
      message:
          '“$title” will be removed from your history. This can’t be undone.',
    );
  }
}

class DeleteAllChatsDialog extends StatelessWidget {
  const DeleteAllChatsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return const AiConfirmDialog(
      title: 'Delete all chats?',
      message: 'Your entire chat history will be removed. This can’t be undone.',
      confirmLabel: 'Delete all',
      icon: Icons.delete_sweep_outlined,
    );
  }
}
