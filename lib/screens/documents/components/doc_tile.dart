import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../ai_chat/ai_chat_widgets.dart';

class DocTile extends StatelessWidget {
  final String name;
  final String type;
  final String size;
  final IconData icon;
  final VoidCallback? onTap;

  const DocTile({
    super.key,
    required this.name,
    required this.type,
    required this.size,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.backgroundMint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 22, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: pjs(
                    size: 14,
                    weight: FontWeight.w700,
                    color: const Color(0xFF111827),
                  ),
                ),
                Text(
                  '$type · $size',
                  style: pjs(
                    size: 11.5,
                    weight: FontWeight.w400,
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert_rounded,
              size: 20, color: Color(0xFF9CA3AF)),
        ],
      ),
      ),
    );
  }
}
