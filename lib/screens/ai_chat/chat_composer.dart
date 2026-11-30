import 'package:flutter/material.dart';

import 'ai_chat_widgets.dart';
import 'components/composer_hint_row.dart';
import 'components/composer_round_icon.dart';

/// The dark floating composer used across the AI chat screens.
class ChatComposer extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback? onSend;
  final VoidCallback? onMic;
  final VoidCallback? onAttach;
  final ValueChanged<String>? onChanged;
  final bool showAttach;
  final String hintText;

  const ChatComposer({
    super.key,
    required this.controller,
    this.onSend,
    this.onMic,
    this.onAttach,
    this.onChanged,
    this.showAttach = false,
    this.hintText = 'Type your question...',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 21),
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      decoration: BoxDecoration(
        color: const Color(0xFF181A1F),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const ComposerHintRow(),
          const SizedBox(height: 2),
          Row(
            children: [
              if (showAttach)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ComposerRoundIcon(
                    icon: Icons.attach_file_rounded,
                    background: const Color(0xFF262930),
                    iconColor: const Color(0xFFD1D5DB),
                    onTap: onAttach,
                  ),
                ),
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  onSubmitted: (_) => onSend?.call(),
                  style: pjs(
                    size: 14,
                    weight: FontWeight.w400,
                    color: Colors.white,
                    height: 20 / 14,
                  ),
                  cursorColor: Colors.white,
                  decoration: InputDecoration.collapsed(
                    hintText: hintText,
                    hintStyle: pjs(
                      size: 14,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                      height: 20 / 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ComposerRoundIcon(
                icon: Icons.mic_none_rounded,
                background: const Color(0xFF262930),
                iconColor: const Color(0xFFD1D5DB),
                onTap: onMic,
              ),
              const SizedBox(width: 6),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller,
                builder: (_, value, _) {
                  final hasText = value.text.trim().isNotEmpty;
                  return GestureDetector(
                    onTap: onSend,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: hasText
                            ? Colors.white
                            : const Color(0xFF3A3D45),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: 18,
                        color:
                            hasText ? const Color(0xFF0F172A) : Colors.white70,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
