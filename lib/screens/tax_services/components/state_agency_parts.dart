import 'package:flutter/material.dart';

import '../../ai_chat/ai_chat_widgets.dart';

class StateBadgeRow extends StatelessWidget {
  final String code;
  final String name;
  final bool selected;
  final bool showCode;
  final VoidCallback onTap;

  const StateBadgeRow({
    super.key,
    required this.code,
    required this.name,
    required this.selected,
    this.showCode = true,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            if (showCode) ...[
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xFF168DB3)
                      : const Color(0xFFE6F8FC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  code,
                  style: pjs(
                    size: 12,
                    weight: FontWeight.w700,
                    color: selected ? Colors.white : const Color(0xFF168DB3),
                  ),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                name,
                style: pjs(
                  size: 14.5,
                  weight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: const Color(0xFF111827),
                ),
              ),
            ),
            if (selected)
              Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Color(0xFF168DB3),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 14,
                  color: Colors.white,
                ),
              )
            else
              const Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: Color(0xFF94A3B8),
              ),
          ],
        ),
      ),
    );
  }
}

class AgencyInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const AgencyInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFE6F8FC),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 17, color: const Color(0xFF168DB3)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: pjs(
                    size: 11.5,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: pjs(
                    size: 14.5,
                    weight: FontWeight.w600,
                    color: const Color(0xFF111827),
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

class AgencyFooterNote extends StatelessWidget {
  const AgencyFooterNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.help_outline_rounded,
            size: 16,
            color: Color(0xFF168DB3),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Opens the official state website in your browser. TaxRelief gpt. is not affiliated with state agencies.',
              style: pjs(
                size: 12,
                weight: FontWeight.w400,
                color: const Color(0xFF475569),
                height: 18 / 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
