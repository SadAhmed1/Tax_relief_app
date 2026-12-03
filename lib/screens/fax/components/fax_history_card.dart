import 'package:flutter/material.dart';

import '../../../data/models/content_models.dart';
import '../../ai_chat/ai_chat_widgets.dart';

class FaxHistoryCard extends StatelessWidget {
  final FaxModel fax;
  final VoidCallback onTap;
  final VoidCallback onRetry;

  const FaxHistoryCard({
    super.key,
    required this.fax,
    required this.onTap,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final status = fax.status.toLowerCase();
    final isFailed = status == 'failed';
    final isSending = status == 'sending';
    final fg = isFailed
        ? const Color(0xFFDC2626)
        : isSending
            ? const Color(0xFFD97706)
            : const Color(0xFF10B981);
    final bg = isFailed
        ? const Color(0xFFFEF2F2)
        : isSending
            ? const Color(0xFFFEF3C7)
            : const Color(0xFFE7F8F0);
    final label = isFailed
        ? 'Failed'
        : isSending
            ? 'Sending'
            : 'Delivered';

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
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.print_outlined, size: 20, color: fg),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fax.documentName.isNotEmpty
                        ? fax.documentName
                        : fax.recipientName,
                    style: pjs(
                      size: 14.5,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    fax.recipientName,
                    style: pjs(
                      size: 12,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    fax.dateLabel,
                    style: pjs(
                      size: 11,
                      weight: FontWeight.w400,
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '● $label',
                    style: pjs(size: 11, weight: FontWeight.w600, color: fg),
                  ),
                ),
                if (isFailed) ...[
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: onRetry,
                    child: Text(
                      'Retry',
                      style: pjs(
                        size: 12,
                        weight: FontWeight.w600,
                        color: const Color(0xFF168DB3),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
