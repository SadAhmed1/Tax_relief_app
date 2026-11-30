import 'package:flutter/material.dart';

import 'chat_ai_bubble.dart';
import 'chat_user_bubble.dart';

export 'chat_ai_bubble.dart';
export 'chat_user_bubble.dart';
export 'tax_bracket_card.dart';

class MessageTile extends StatelessWidget {
  final ChatMessage message;

  const MessageTile({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    if (message.sender == Sender.user) {
      return UserBubble(text: message.text);
    }
    return AiBubble(message: message);
  }
}
