import 'package:flutter/material.dart';

import 'ai_text_styles.dart';

/// Rounded suggestion chip shown above the composer.
class PromptChip extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color? iconColor;
  final VoidCallback? onTap;

  const PromptChip({
    super.key,
    required this.text,
    this.icon,
    this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(color: Colors.white.withValues(alpha: 0.6)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
            BoxShadow(
              color: const Color(0xFF00478F).withValues(alpha: 0.08),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: iconColor ?? const Color(0xFF334155)),
              const SizedBox(width: 6),
            ],
            Text(
              text,
              style: pjs(
                size: 12,
                weight: FontWeight.w600,
                color: const Color(0xFF334155),
                height: 18 / 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
