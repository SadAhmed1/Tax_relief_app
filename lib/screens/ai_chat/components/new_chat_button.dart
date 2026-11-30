import 'package:flutter/material.dart';

import '../ai_chat_widgets.dart';

class NewChatButton extends StatelessWidget {
  final VoidCallback? onTap;

  const NewChatButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF1E1F24),
          borderRadius: BorderRadius.circular(9999),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 15,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.edit_outlined, size: 17, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              'New Chat',
              style: pjs(
                size: 14,
                weight: FontWeight.w700,
                color: Colors.white,
                height: 20 / 14,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded,
                size: 17, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
