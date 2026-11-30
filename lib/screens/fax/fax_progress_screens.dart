import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'fax_progress_screens_controller.dart';

class SendingFaxScreen extends StatelessWidget {
  const SendingFaxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments is Map ? Get.arguments as Map : const {};
    final doc = args['documentTitle']?.toString() ?? 'Form 1040.pdf';
    final recipient = args['recipient']?.toString() ?? 'IRS Processing Center';
    final fax = args['faxNumber']?.toString() ?? '1-855-123-4567';

    return GetBuilder<SendingFaxScreenController>(
      init: SendingFaxScreenController(),
      builder: (_) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
                children: [
                  Row(
                    children: [
                      const CircularBackButton(),
                      const SizedBox(width: 16),
                      Text(
                        'Sending Fax',
                        style: pjs(
                            size: 18,
                            weight: FontWeight.w700,
                            color: const Color(0xFF111827)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Center(
                    child: Image.asset(
                      'assets/images/figma/6baf53af-modern-teal-printer-with-send-icon-1-1.png',
                      width: 170,
                      height: 140,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => const Icon(Icons.print_rounded,
                          size: 80, color: Color(0xFF168DB3)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Sending Your Fax...',
                    textAlign: TextAlign.center,
                    style: pjs(
                        size: 21,
                        weight: FontWeight.w800,
                        color: const Color(0xFF111827)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please wait while we securely send your\ndocument.',
                    textAlign: TextAlign.center,
                    style: pjs(
                        size: 13.5,
                        color: const Color(0xFF6B7280),
                        height: 20 / 13.5),
                  ),
                  const SizedBox(height: 22),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: const LinearProgressIndicator(
                      value: 0.65,
                      minHeight: 7,
                      backgroundColor: Color(0xFFE0F2FE),
                      color: Color(0xFF0B7FA8),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Sending... 65%',
                    textAlign: TextAlign.center,
                    style: pjs(
                        size: 13,
                        weight: FontWeight.w600,
                        color: const Color(0xFF111827)),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        _MetaRow(Icons.description_outlined, 'Document', doc),
                        const SizedBox(height: 12),
                        _MetaRow(
                            Icons.person_outline_rounded, 'Recipient', recipient),
                        const SizedBox(height: 12),
                        _MetaRow(Icons.print_outlined, 'Fax Number', fax),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MetaRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _MetaRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 17, color: const Color(0xFF168DB3)),
        const SizedBox(width: 10),
        Text(label, style: pjs(size: 13, color: const Color(0xFF6B7280))),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: pjs(
                size: 13.5,
                weight: FontWeight.w700,
                color: const Color(0xFF111827)),
          ),
        ),
      ],
    );
  }
}
