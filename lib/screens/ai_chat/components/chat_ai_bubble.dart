import 'package:flutter/material.dart';

import '../ai_chat_widgets.dart';
import 'chat_user_bubble.dart';
import 'tax_bracket_card.dart';

export 'thinking_bubble.dart';

class AiBubble extends StatelessWidget {
  final ChatMessage message;

  const AiBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2, right: 10),
            child: AiAvatar(size: 26),
          ),
          Expanded(
            child: AiCard(message: message),
          ),
        ],
      ),
    );
  }
}

class AiCard extends StatelessWidget {
  final ChatMessage message;

  const AiCard({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.94),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichAnswer(text: message.text),
              if (message.showStats) ...[
                const SizedBox(height: 14),
                const TaxBracketCard(),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: const [
            AiActionIcon(Icons.copy_rounded),
            SizedBox(width: 26),
            AiActionIcon(Icons.thumb_up_alt_outlined),
            SizedBox(width: 26),
            AiActionIcon(Icons.thumb_down_alt_outlined),
            SizedBox(width: 26),
            AiActionIcon(Icons.volume_up_outlined),
          ],
        ),
      ],
    );
  }
}

class RichAnswer extends StatelessWidget {
  final String text;

  const RichAnswer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final base = pjs(
      size: 13.5,
      weight: FontWeight.w400,
      color: const Color(0xFF1F2937),
      height: 22 / 13.5,
    );

    final spans = <TextSpan>[];
    final boldSplit = text.split('**');
    for (var i = 0; i < boldSplit.length; i++) {
      final isBold = i.isOdd;
      final chunk = boldSplit[i];
      final parts = chunk.split(r'$');
      for (var j = 0; j < parts.length; j++) {
        if (j == 0) {
          spans.add(TextSpan(
            text: parts[j],
            style: base.copyWith(
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            ),
          ));
        } else {
          spans.add(TextSpan(
            text: '\$${parts[j]}',
            style: base.copyWith(
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
              color: const Color(0xFF1B9FC1),
            ),
          ));
        }
      }
    }

    return Text.rich(TextSpan(children: spans));
  }
}

class AiActionIcon extends StatelessWidget {
  final IconData icon;

  const AiActionIcon(this.icon, {super.key});

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: 18, color: const Color(0xFF9CA3AF));
  }
}
