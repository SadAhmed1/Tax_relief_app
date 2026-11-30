import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../ai_text_styles.dart';

class DisclaimerRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const DisclaimerRow({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.backgroundMint,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 22, color: AppColors.primary),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: pjs(
                  size: 15,
                  weight: FontWeight.w700,
                  color: const Color(0xFF111827),
                  height: 21 / 15,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                body,
                style: pjs(
                  size: 12,
                  weight: FontWeight.w400,
                  color: const Color(0xFF6B7280),
                  height: 18 / 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
