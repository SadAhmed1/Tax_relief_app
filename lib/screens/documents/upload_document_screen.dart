import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/upload_sheet_parts.dart';
import 'upload_document_screen_controller.dart';

class UploadDocumentScreen extends StatelessWidget {
  const UploadDocumentScreen({super.key});

  static const _categories = [
    ('Income Documents', 'Salary slips, income statements'),
    ('Tax Returns', 'Previous tax returns and filings'),
    ('Receipts', 'Payments and purchase receipts'),
    ('Business Expenses', 'Invoices and business costs'),
    ('Other Documents', 'Other tax-related files'),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UploadDocumentScreenController>(
      init: UploadDocumentScreenController(),
      builder: (c) {
        return Scaffold(
          body: Stack(
            children: [
              const SkyGradientBackground(child: SizedBox.expand()),
              Container(color: const Color(0xFF0F172A).withValues(alpha: 0.45)),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  constraints: const BoxConstraints(maxHeight: 680),
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 44,
                            height: 5,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE2E8F0),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Choose a category',
                                    style: pjs(
                                      size: 20,
                                      weight: FontWeight.w800,
                                      color: const Color(0xFF0F172A),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Where should we keep this document?',
                                    style: pjs(
                                      size: 13,
                                      weight: FontWeight.w400,
                                      color: const Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Get.back(),
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF1F5F9),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close_rounded,
                                  size: 16,
                                  color: Color(0xFF364153),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: c.pickFile,
                          child: const UploadFilePreviewCard(),
                        ),
                        const SizedBox(height: 16),
                        for (final cat in _categories) ...[
                          UploadCategoryOptionRow(
                            title: cat.$1,
                            subtitle: cat.$2,
                            selected: c.category == cat.$1,
                            onTap: () => c.run(() => c.category = cat.$1),
                          ),
                          const SizedBox(height: 8),
                        ],
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: c.isLoading
                                ? null
                                : () => c.saveDocument(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF18191E),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: const StadiumBorder(),
                            ),
                            child: Text(
                              'Save Document',
                              style: pjs(
                                size: 15,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
