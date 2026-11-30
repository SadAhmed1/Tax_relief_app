import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';

class SendFaxScreen extends StatelessWidget {
  const SendFaxScreen({super.key});

  static const _steps = [
    (
      Icons.note_add_outlined,
      'Select a Document',
      'Choose an IRS form or PDF file',
      AppRoutes.selectDocument,
    ),
    (
      Icons.visibility_outlined,
      'Preview Document',
      'Review your document',
      AppRoutes.previewFax,
    ),
    (
      Icons.person_outline_rounded,
      'Enter Recipient Details',
      'Add recipient name and fax number',
      AppRoutes.addFaxDetails,
    ),
    (
      Icons.send_outlined,
      'Send Fax',
      'Track status and get confirmation',
      AppRoutes.faxHistory,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
            children: [
              Row(
                children: [
                  CircularBackButton(onPressed: () => Get.back()),
                  const SizedBox(width: 16),
                  Text(
                    'Send a Fax',
                    style: pjs(
                      size: 18,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Center(
                child: Image.asset(
                  'assets/images/figma/6baf53af-modern-teal-printer-with-send-icon-1-1.png',
                  width: 210,
                  height: 170,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.print_rounded,
                    size: 96,
                    color: Color(0xFF168DB3),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              for (final step in _steps) ...[
                GestureDetector(
                  onTap: () => Get.toNamed(step.$4),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0F172A)
                              .withValues(alpha: 0.04),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE6F8FC),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            step.$1,
                            size: 19,
                            color: const Color(0xFF168DB3),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                step.$2,
                                style: pjs(
                                  size: 14.5,
                                  weight: FontWeight.w700,
                                  color: const Color(0xFF111827),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                step.$3,
                                style: pjs(
                                  size: 12,
                                  weight: FontWeight.w400,
                                  color: const Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: Color(0xFF94A3B8),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 12),
              PrimaryButton(
                text: 'Start Sending Fax',
                onPressed: () => Get.toNamed(AppRoutes.selectDocument),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
