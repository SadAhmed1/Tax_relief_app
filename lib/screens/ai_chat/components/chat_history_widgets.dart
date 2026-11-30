import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../ai_chat_widgets.dart';

class Conversation {
  final String? id;
  final String title;
  final String subtitle;
  final String time;

  const Conversation({
    this.id,
    required this.title,
    required this.subtitle,
    required this.time,
  });
}

class ConversationTile extends StatelessWidget {
  final Conversation conversation;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const ConversationTile({
    super.key,
    required this.conversation,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.auto_awesome,
                  size: 18, color: Color(0xFF3A9DBB)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    conversation.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: pjs(
                      size: 13.5,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                      height: 19 / 13.5,
                    ),
                  ),
                  Text(
                    conversation.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: pjs(
                      size: 11.5,
                      weight: FontWeight.w400,
                      color: const Color(0xFF9CA3AF),
                      height: 17 / 11.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              conversation.time,
              style: pjs(
                size: 11.5,
                weight: FontWeight.w400,
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyHistory extends StatelessWidget {
  final VoidCallback? onStartChat;

  const EmptyHistory({super.key, this.onStartChat});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: const Color(0xFFE0F7FA).withValues(alpha: 0.75),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.chat_bubble_outline_rounded,
                  size: 42, color: AppColors.primary),
            ),
            const SizedBox(height: 28),
            Text(
              'No conversations yet',
              textAlign: TextAlign.center,
              style: pjs(
                size: 20,
                weight: FontWeight.w700,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Ask your first tax question and it will show up here.',
              textAlign: TextAlign.center,
              style: pjs(
                size: 13,
                weight: FontWeight.w400,
                color: const Color(0xFF6B7280),
                height: 20 / 13,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: onStartChat,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E1F24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Start a New Chat',
                  style: pjs(
                    size: 15,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
