import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../ai_chat_widgets.dart';

/// "Add to your question" bottom sheet from the design.
class AttachSheet extends StatelessWidget {
  const AttachSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Add to your question',
                        style: pjs(
                          size: 24,
                          weight: FontWeight.w800,
                          color: const Color(0xFF111827),
                          height: 32 / 24,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Attach a document and ask the AI about it.',
                        style: pjs(
                          size: 13,
                          weight: FontWeight.w400,
                          color: const Color(0xFF6B7280),
                          height: 20 / 13,
                        ),
                      ),
                    ],
                  ),
                ),
                AiCircleButton(
                  icon: Icons.close_rounded,
                  background: const Color(0xFFF3F4F6),
                  iconColor: const Color(0xFF6B7280),
                  onTap: () => Get.back(),
                ),
              ],
            ),
            const SizedBox(height: 18),
            AttachOption(
              icon: Icons.folder_outlined,
              title: 'My Documents',
              subtitle: 'Pick a file you already uploaded',
              onTap: () => Get.back(),
            ),
            const SizedBox(height: 10),
            AttachOption(
              icon: Icons.image_outlined,
              title: 'Photo or screenshot',
              subtitle: 'Choose from your photo library',
              onTap: () => Get.back(),
            ),
            const SizedBox(height: 10),
            AttachOption(
              icon: Icons.picture_as_pdf_outlined,
              title: 'Upload a PDF',
              subtitle: 'From Files, email or your bank app',
              onTap: () => Get.back(),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                'Hide SSN, bank and card numbers before sharing. Files are used only to answer this question. PDF, JPG or PNG up to 25 MB.',
                style: pjs(
                  size: 12,
                  weight: FontWeight.w400,
                  color: const Color(0xFFB45309),
                  height: 18 / 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AttachOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const AttachOption({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 22, color: const Color(0xFF111827)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: pjs(
                      size: 16,
                      weight: FontWeight.w600,
                      color: const Color(0xFF111827),
                      height: 22 / 16,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: pjs(
                      size: 13,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                      height: 20 / 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                size: 22, color: Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}
