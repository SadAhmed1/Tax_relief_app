import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class FaxTimelineStep extends StatelessWidget {
  final String title;
  final String sub;
  final bool hasLine;

  const FaxTimelineStep(this.title, this.sub, this.hasLine, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            const Icon(Icons.check_circle_rounded,
                size: 20, color: Color(0xFF22C55E)),
            if (hasLine)
              Container(width: 2, height: 22, color: const Color(0xFF22C55E)),
          ],
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: pjs(
                    size: 13.5,
                    weight: FontWeight.w700,
                    color: const Color(0xFF111827))),
            Text(sub, style: pjs(size: 12, color: const Color(0xFF6B7280))),
          ],
        ),
      ],
    );
  }
}

class FaxKvRow extends StatelessWidget {
  final String k;
  final String v;

  const FaxKvRow(this.k, this.v, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(k, style: pjs(size: 13, color: const Color(0xFF6B7280))),
        const Spacer(),
        Text(v,
            style: pjs(
                size: 13.5,
                weight: FontWeight.w700,
                color: const Color(0xFF111827))),
      ],
    );
  }
}

class FaxToolBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const FaxToolBtn({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F6F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: const Color(0xFF111827)),
          ),
          const SizedBox(height: 5),
          Text(label,
              style: pjs(
                  size: 11.5,
                  weight: FontWeight.w500,
                  color: const Color(0xFF4B5563))),
        ],
      ),
    );
  }
}

class FaxTabChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const FaxTabChip({
    super.key,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF111827) : Colors.white,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: pjs(
            size: 13,
            weight: FontWeight.w600,
            color: active ? Colors.white : const Color(0xFF374151),
          ),
        ),
      ),
    );
  }
}
