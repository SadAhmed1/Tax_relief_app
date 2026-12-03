import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class FaxFormPreviewCard extends StatelessWidget {
  const FaxFormPreviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('1040',
                  style: pjs(
                      size: 15,
                      weight: FontWeight.w800,
                      color: const Color(0xFF111827))),
              Text('2024 · OMB No. 1545-0074',
                  style: pjs(size: 10, color: const Color(0xFF6B7280))),
            ],
          ),
          Text('U.S. Individual Income Tax Return',
              style: pjs(
                  size: 10.5,
                  weight: FontWeight.w600,
                  color: const Color(0xFF374151))),
          const Divider(height: 16, color: Color(0xFFE5E7EB)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('JOHN D.',
                  style: pjs(
                      size: 10,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827))),
              Text('***-**-6789',
                  style: pjs(size: 10, color: const Color(0xFF6B7280))),
            ],
          ),
          Text('742 EVERGREEN TERRACE, APT 4B',
              style: pjs(size: 9.5, color: const Color(0xFF6B7280))),
          const Divider(height: 16, color: Color(0xFFE5E7EB)),
          for (final r in const [
            ('1a', 'Total amount from Form(s) W-2', '\$ 64,850.00'),
            ('2b', 'Taxable interest', '\$ 142.30'),
            ('9', 'Total income', '\$ 64,992.30'),
            ('12', 'Standard deduction', '\$ 14,600.00'),
            ('15', 'Taxable income', '\$ 50,392.30'),
            ('34', 'Refund overpaid', '\$ 1,240.00'),
          ])
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  SizedBox(
                      width: 24,
                      child: Text(r.$1,
                          style: pjs(
                              size: 9.5,
                              weight: FontWeight.w700,
                              color: const Color(0xFF374151)))),
                  Expanded(
                      child: Text(r.$2,
                          overflow: TextOverflow.ellipsis,
                          style: pjs(
                              size: 9.5, color: const Color(0xFF4B5563)))),
                  Text(r.$3,
                      style: pjs(
                          size: 9.5,
                          weight: FontWeight.w700,
                          color: r.$1 == '34'
                              ? const Color(0xFF059669)
                              : const Color(0xFF111827))),
                ],
              ),
            ),
          const SizedBox(height: 44),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Sign Here',
                  style: pjs(
                      size: 9,
                      weight: FontWeight.w600,
                      color: const Color(0xFF374151))),
              Text('John Doe',
                  style: pjs(
                      size: 11,
                      weight: FontWeight.w600,
                      color: const Color(0xFF1D4ED8))),
            ],
          ),
        ],
      ),
    );
  }
}
