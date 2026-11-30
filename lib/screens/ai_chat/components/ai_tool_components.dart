import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../ai_chat_widgets.dart';

class ToolHeaderCard extends StatelessWidget {
  final IconData icon;
  final String heading;
  final String description;

  const ToolHeaderCard({
    super.key,
    required this.icon,
    required this.heading,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF11566B), Color(0xFF1F8FB0)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 26, color: AppColors.primary),
          ),
          const SizedBox(height: 18),
          Text(
            heading,
            style: pjs(
              size: 21,
              weight: FontWeight.w800,
              color: Colors.white,
              height: 28 / 21,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: pjs(
              size: 13,
              weight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.9),
              height: 20 / 13,
            ),
          ),
        ],
      ),
    );
  }
}

class HowItWorksList extends StatelessWidget {
  final List<(String, String)> steps;

  const HowItWorksList({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          for (var i = 0; i < steps.length; i++) ...[
            if (i > 0)
              const Divider(
                height: 1,
                color: Color(0xFFEFF2F5),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE0F7FA),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${i + 1}',
                      style: pjs(
                        size: 13,
                        weight: FontWeight.w700,
                        color: const Color(0xFF0E7490),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          steps[i].$1,
                          style: pjs(
                            size: 14.5,
                            weight: FontWeight.w700,
                            color: const Color(0xFF111827),
                          ),
                        ),
                        Text(
                          steps[i].$2,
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
            ),
          ],
        ],
      ),
    );
  }
}

class AskRow extends StatelessWidget {
  final String question;
  final VoidCallback? onTap;

  const AskRow({super.key, required this.question, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            const Icon(Icons.auto_awesome,
                size: 16, color: Color(0xFF0E7490)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                question,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: pjs(
                  size: 13.5,
                  weight: FontWeight.w500,
                  color: const Color(0xFF111827),
                ),
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                size: 20, color: Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}
