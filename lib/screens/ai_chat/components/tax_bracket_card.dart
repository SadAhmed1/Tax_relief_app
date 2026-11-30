import 'package:flutter/material.dart';

import '../ai_chat_widgets.dart';

class TaxBracketCard extends StatelessWidget {
  const TaxBracketCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1C6E8C), Color(0xFF2E9FC0)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 7,
                height: 7,
                margin: const EdgeInsets.only(top: 6),
                decoration: const BoxDecoration(
                  color: Color(0xFF34D399),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '2024 TAX BRACKET\nFLOW',
                style: pjs(
                  size: 11,
                  weight: FontWeight.w700,
                  color: Colors.white,
                  height: 15 / 11,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Gross',
                        style: pjs(
                          size: 11,
                          weight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                      Text(
                        '\$85,000',
                        style: pjs(
                          size: 20,
                          weight: FontWeight.w700,
                          color: Colors.white,
                          height: 26 / 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Taxable Income',
                      style: pjs(
                        size: 11,
                        weight: FontWeight.w400,
                        color: const Color(0xFF8FE3C6),
                      ),
                    ),
                    Text(
                      '\$70,400',
                      style: pjs(
                        size: 20,
                        weight: FontWeight.w700,
                        color: Colors.white,
                        height: 26 / 20,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                'Standard Deduction applied',
                style: pjs(
                  size: 11,
                  weight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
              const Spacer(),
              Text(
                '−\$14,600',
                style: pjs(
                  size: 12,
                  weight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
