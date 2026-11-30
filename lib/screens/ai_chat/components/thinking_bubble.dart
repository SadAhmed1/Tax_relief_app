import 'package:flutter/material.dart';

import '../ai_chat_widgets.dart';

class ThinkingBubble extends StatelessWidget {
  const ThinkingBubble({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.only(right: 10),
            child: AiAvatar(size: 26),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Dot(color: Color(0xFF1BA3C4)),
                const SizedBox(width: 4),
                const Dot(color: Color(0xFF8FD6E6)),
                const SizedBox(width: 4),
                const Dot(color: Color(0xFFD6EEF4)),
                const SizedBox(width: 8),
                Text(
                  'Thinking...',
                  style: pjs(
                    size: 12,
                    weight: FontWeight.w600,
                    color: const Color(0xFF374151),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Dot extends StatelessWidget {
  final Color color;

  const Dot({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
