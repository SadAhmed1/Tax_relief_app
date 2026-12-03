import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class SubscriptionPlanBanner extends StatelessWidget {
  const SubscriptionPlanBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0B3442), Color(0xFF0B5B75), Color(0xFF168DB3)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '👑 Premium Monthly',
                  style: pjs(
                    size: 17,
                    weight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF34C759).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '● Active',
                  style: pjs(
                    size: 11,
                    weight: FontWeight.w700,
                    color: const Color(0xFF4ADE80),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '\$14.99',
                style: pjs(
                  size: 32,
                  weight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '/month',
                style: pjs(
                  size: 13,
                  weight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Renews automatically on Dec 16, 2026',
            style: pjs(
              size: 13,
              weight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }
}

class SubscriptionKvRow extends StatelessWidget {
  final String label;
  final String value;

  const SubscriptionKvRow({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: pjs(
                size: 14,
                weight: FontWeight.w400,
                color: const Color(0xFF64748B),
              ),
            ),
          ),
          Text(
            value,
            style: pjs(
              size: 14,
              weight: FontWeight.w600,
              color: const Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }
}
