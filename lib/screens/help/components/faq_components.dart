import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class FaqTile extends StatelessWidget {
  final String question;
  final String answer;
  final bool open;
  final VoidCallback? onTap;

  const FaqTile({
    super.key,
    required this.question,
    required this.answer,
    required this.open,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    question,
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w700,
                      color: const Color(0xFF0F172A),
                      height: 17 / 14,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  open ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                  size: 20,
                  color: const Color(0xFF94A3B8),
                ),
              ],
            ),
            if (open) ...[
              const SizedBox(height: 8),
              Text(
                answer,
                style: pjs(
                  size: 12,
                  weight: FontWeight.w400,
                  color: const Color(0xFF475569),
                  height: 19 / 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class ContactSupportCard extends StatelessWidget {
  final VoidCallback? onTap;

  const ContactSupportCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF084E65), Color(0xFF0B5B75), Color(0xFF2AACC3)],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Still need help?',
                  style: pjs(
                    size: 15,
                    weight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Our team replies within 24 hours.',
                  style: pjs(
                    size: 12,
                    weight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onTap,
            child: Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'Contact',
                style: pjs(
                  size: 13,
                  weight: FontWeight.w600,
                  color: const Color(0xFF18191E),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
