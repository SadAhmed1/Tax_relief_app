import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Small square icon tile used inside list rows and feature cards.
class IconTile extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color background;
  final Color iconColor;
  final double radius;

  const IconTile({
    super.key,
    required this.icon,
    this.size = 46,
    this.background = const Color(0xFFE0F7FA),
    this.iconColor = AppColors.primary,
    this.radius = 13,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(icon, size: size * 0.5, color: iconColor),
    );
  }
}
