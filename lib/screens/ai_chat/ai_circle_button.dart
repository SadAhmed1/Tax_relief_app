import 'package:flutter/material.dart';

/// Circular translucent header button (back, close, history...).
class AiCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color background;
  final Color iconColor;

  const AiCircleButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 36,
    this.background = Colors.white,
    this.iconColor = const Color(0xFF9CA3AF),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: background,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Icon(icon, size: size * 0.45, color: iconColor),
      ),
    );
  }
}
