import 'package:flutter/material.dart';

import '../ai_chat_widgets.dart';

/// "Listening..." voice input sheet.
class VoiceInputSheet extends StatelessWidget {
  const VoiceInputSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Listening...',
              style: pjs(
                size: 24,
                weight: FontWeight.w800,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Speak your tax question clearly',
              style: pjs(
                size: 13,
                weight: FontWeight.w400,
                color: const Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 28),
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF0891B2).withValues(alpha: 0.12),
              ),
              child: Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF0891B2),
                  ),
                  child: const Icon(Icons.mic_rounded,
                      color: Colors.white, size: 30),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Tap the mic again to stop',
              style: pjs(
                size: 12,
                weight: FontWeight.w400,
                color: const Color(0xFF9CA3AF),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
