import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class SubTabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const SubTabButton({
    super.key,
    required this.label,
    required this.selected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF1F2025) : const Color(0xFFF3F6F8),
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Text(
          label,
          style: pjs(
            size: 13,
            weight: FontWeight.w400,
            color: selected ? Colors.white : const Color(0xFF4B5563),
          ),
        ),
      ),
    );
  }
}

class DarkGradientPlanCard extends StatelessWidget {
  final String price;
  final String periodLabel;
  final String badgeLabel;
  final List<String> features;
  final bool selected;
  final List<Color> fillColors;
  final VoidCallback? onTap;

  const DarkGradientPlanCard({
    super.key,
    required this.price,
    required this.periodLabel,
    required this.badgeLabel,
    required this.features,
    required this.selected,
    required this.fillColors,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: selected
                ? const [Color(0xFFC9780E), Color(0xFF0057B5)]
                : [
                    Colors.white.withValues(alpha: 0.2),
                    Colors.white.withValues(alpha: 0.12),
                  ],
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: fillColors,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    price,
                    style: pjs(
                      size: 32,
                      weight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '/ $periodLabel',
                    style: pjs(
                      size: 10,
                      weight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFCC00).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(29),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('🔥', style: TextStyle(fontSize: 11)),
                        const SizedBox(width: 3),
                        Text(
                          badgeLabel,
                          style: inter(
                            size: 10,
                            weight: FontWeight.w400,
                            color: const Color(0xFFFFCC00),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              for (int i = 0; i < features.length; i++) ...[
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFCC00).withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.done_all_rounded,
                        size: 11,
                        color: Color(0xFFFFCC00),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        features[i],
                        style: pjs(
                          size: 12,
                          weight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                if (i < features.length - 1) const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
