import 'package:flutter/material.dart';

import '../ai_chat_widgets.dart';

enum Sender { user, ai }

class ChatMessage {
  final Sender sender;
  final String text;
  final bool showStats;

  const ChatMessage({
    required this.sender,
    required this.text,
    this.showStats = false,
  });
}

class UserBubble extends StatelessWidget {
  final String text;

  const UserBubble({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18, left: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF2AB1D1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              text,
              style: pjs(
                size: 13.5,
                weight: FontWeight.w400,
                color: Colors.white,
                height: 21 / 13.5,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '9:41 AM',
                style: pjs(
                  size: 11,
                  weight: FontWeight.w400,
                  color: const Color(0xFF9CA3AF),
                  height: 16 / 11,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.done_all_rounded,
                  size: 14, color: Color(0xFF2AB1D1)),
            ],
          ),
        ],
      ),
    );
  }
}
