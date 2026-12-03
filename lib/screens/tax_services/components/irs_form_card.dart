import 'package:flutter/material.dart';

import '../../../data/models/content_models.dart';
import '../../ai_chat/ai_chat_widgets.dart';

class IrsFormCard extends StatelessWidget {
  final IrsFormModel form;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onSave;

  const IrsFormCard({
    super.key,
    required this.form,
    required this.isSaved,
    required this.onTap,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0F172A).withValues(alpha: 0.04),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  form.code,
                  style: pjs(
                    size: 13,
                    weight: FontWeight.w700,
                    color: const Color(0xFFDC2626),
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
                    form.title,
                    style: pjs(
                      size: 14.5,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    form.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: pjs(
                      size: 12,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    form.category,
                    style: pjs(
                      size: 11,
                      weight: FontWeight.w400,
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onSave,
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: isSaved
                      ? const Color(0xFF22C55E)
                      : const Color(0xFFE6F8FC),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isSaved ? Icons.check_rounded : Icons.download_rounded,
                  size: 18,
                  color: isSaved ? Colors.white : const Color(0xFF168DB3),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
