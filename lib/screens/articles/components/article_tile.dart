import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../../ai_chat/ai_chat_widgets.dart';

class ArticleTile extends StatelessWidget {
  final String category;
  final String title;
  final String readTime;
  final bool saved;
  final VoidCallback? onToggleSave;

  const ArticleTile({
    super.key,
    this.category = 'Tax Basics',
    required this.title,
    required this.readTime,
    this.saved = false,
    this.onToggleSave,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/figma/9cf9306b-tax-calculator-and-papers.jpg',
              width: 68,
              height: 68,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 68,
                height: 68,
                color: AppColors.backgroundMint,
                child: const Icon(
                  Icons.article_outlined,
                  size: 28,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: pjs(
                    size: 11.5,
                    weight: FontWeight.w500,
                    color: const Color(0xFF168DB3),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: pjs(
                    size: 14.5,
                    weight: FontWeight.w700,
                    color: const Color(0xFF111827),
                    height: 19 / 14.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  readTime,
                  style: pjs(
                    size: 11,
                    weight: FontWeight.w400,
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onToggleSave,
            child: Padding(
              padding: const EdgeInsets.only(left: 6, top: 2),
              child: Icon(
                saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                size: 20,
                color: saved ? const Color(0xFF168DB3) : const Color(0xFF94A3B8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
