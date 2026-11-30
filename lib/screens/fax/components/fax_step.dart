import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../ai_chat/ai_chat_widgets.dart';

class FaxStep extends StatelessWidget {
  final int number;
  final String title;
  final String subtitle;
  final bool done;

  const FaxStep({
    super.key,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: done ? AppColors.primary : AppColors.backgroundMint,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: done
                ? const Icon(Icons.check_rounded, size: 18, color: Colors.white)
                : Text(
                    '$number',
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: pjs(
                    size: 14.5,
                    weight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                Text(
                  subtitle,
                  style: pjs(
                    size: 12,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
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
