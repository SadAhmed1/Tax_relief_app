import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/pdf_editor_parts.dart';
import 'pdf_editor_screen_controller.dart';

class PdfEditorScreen extends StatelessWidget {
  const PdfEditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PdfEditorScreenController>(
      init: PdfEditorScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircularBackButton(
                          backgroundColor: Colors.white,
                          iconColor: const Color(0xFF111827),
                          onPressed: () => Get.back(),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Text(
                            'Edit PDF',
                            style: inter(
                              size: 18,
                              weight: FontWeight.w600,
                              color: const Color(0xFF111827),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: c.isSaving ? null : () => c.saveCopy(context),
                          child: Container(
                            height: 34,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFF18191E),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Save copy',
                              style: pjs(
                                size: 12,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF0F172A)
                                  .withValues(alpha: 0.12),
                              blurRadius: 40,
                              offset: const Offset(0, 16),
                            ),
                          ],
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Form 4868',
                                style: pjs(
                                  size: 22,
                                  weight: FontWeight.w800,
                                  color: const Color(0xFF0F172A),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Application for Automatic Extension of Time To File',
                                style: pjs(
                                  size: 10,
                                  weight: FontWeight.w400,
                                  color: const Color(0xFF475569),
                                ),
                              ),
                              const SizedBox(height: 18),
                              for (int g = 0; g < 3; g++) ...[
                                for (int i = 0; i < 3; i++)
                                  _SkeletonBar(
                                    widthFactor: 1.0,
                                    highlight: g == 1 && i == 0,
                                  ),
                                const _SkeletonBar(widthFactor: 0.54),
                                const SizedBox(height: 6),
                              ],
                              const SizedBox(height: 10),
                              const PdfSelectedTextBox(
                                text: 'Keira Nkosi · Tax year 2026',
                              ),
                              const SizedBox(height: 14),
                              for (int i = 0; i < 3; i++)
                                const _SkeletonBar(widthFactor: 1.0),
                              const _SkeletonBar(widthFactor: 0.54),
                              const SizedBox(height: 22),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Column(
                                  children: [
                                    SizedBox(
                                      width: 124,
                                      height: 36,
                                      child: CustomPaint(
                                        painter: PdfSignaturePainter(),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Signature',
                                      style: pjs(
                                        size: 9,
                                        weight: FontWeight.w400,
                                        color: const Color(0xFF94A3B8),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    PdfEditorToolbar(
                      activeIndex: c.tool,
                      onSelect: (idx) => c.run(() => c.tool = idx),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SkeletonBar extends StatelessWidget {
  final double widthFactor;
  final bool highlight;

  const _SkeletonBar({required this.widthFactor, this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: FractionallySizedBox(
        widthFactor: widthFactor,
        alignment: Alignment.centerLeft,
        child: Container(
          height: highlight ? 16 : 7,
          decoration: BoxDecoration(
            color: highlight
                ? const Color(0xFFFFD60A).withValues(alpha: 0.45)
                : const Color(0xFFEEF2F6),
            borderRadius: BorderRadius.circular(highlight ? 3 : 2),
          ),
        ),
      ),
    );
  }
}
