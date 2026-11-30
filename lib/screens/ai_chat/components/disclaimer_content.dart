import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../ai_text_styles.dart';
import 'disclaimer_row.dart';

class DisclaimerHero extends StatelessWidget {
  const DisclaimerHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.55),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.smart_toy_outlined,
            size: 44,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Before you start',
          textAlign: TextAlign.center,
          style: pjs(
            size: 26,
            weight: FontWeight.w700,
            color: const Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'TaxRelief gpt. uses AI to give general tax\ninformation.',
          textAlign: TextAlign.center,
          style: pjs(
            size: 13,
            weight: FontWeight.w400,
            color: const Color(0xFF6B7280),
            height: 20 / 13,
          ),
        ),
      ],
    );
  }
}

class DisclaimerPointsCard extends StatelessWidget {
  final List<(IconData, String, String)> points;

  const DisclaimerPointsCard({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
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
        children: [
          for (var i = 0; i < points.length; i++) ...[
            if (i > 0) const SizedBox(height: 16),
            DisclaimerRow(
              icon: points[i].$1,
              title: points[i].$2,
              body: points[i].$3,
            ),
          ],
        ],
      ),
    );
  }
}
