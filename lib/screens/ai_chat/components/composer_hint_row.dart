import 'package:flutter/material.dart';

import '../ai_text_styles.dart';

class ComposerHintRow extends StatelessWidget {
  const ComposerHintRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 4, top: 2),
      child: Row(
        children: [
          Text(
            'Ask anything',
            style: pjs(
              size: 11,
              weight: FontWeight.w400,
              color: const Color(0xFF9CA3AF),
              height: 16 / 11,
            ),
          ),
          const Spacer(),
          Container(
            height: 19,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFF252830),
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFBBF24).withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '1 Credit/Message',
                  style: pjs(
                    size: 10,
                    weight: FontWeight.w500,
                    color: const Color(0xFFFCD34D),
                    height: 15 / 10,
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
