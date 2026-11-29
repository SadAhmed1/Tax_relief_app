import 'package:flutter/material.dart';
import '../core/app_colors.dart';

/// Circular icon badge (used for empty states, notification icons, etc.)
class CircularIconBadge extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color backgroundColor;
  final Color iconColor;

  const CircularIconBadge({
    super.key,
    required this.icon,
    this.size = 80,
    this.backgroundColor = const Color(0xFFE0F7FA),
    this.iconColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: size * 0.45, color: iconColor),
    );
  }
}
