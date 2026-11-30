import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/documents_parts.dart';
import 'document_categories_screen_controller.dart';

class DocumentCategoriesScreen extends StatelessWidget {
  const DocumentCategoriesScreen({super.key});

  static const _categories = [
    ('Income Documents', 'Salary slips, income statements', '08'),
    ('Tax Returns', 'Previous tax returns and filings', '08'),
    ('Receipts', 'Payments and purchase receipts', '08'),
    ('Business Expenses', 'Invoices and business costs', '08'),
    ('Other Documents', 'Other tax-related files', '08'),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DocumentCategoriesScreenController>(
      init: DocumentCategoriesScreenController(),
      builder: (c) {
        final q = c.query.trim().toLowerCase();
        final list = _categories
            .where((cat) => q.isEmpty || cat.$1.toLowerCase().contains(q))
            .toList();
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
                        'Documents',
                        style: pjs(
                          size: 18,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      DocTabPill(
                        label: 'My Documents',
                        selected: true,
                        onTap: () {},
                      ),
                      const SizedBox(width: 10),
                      DocTabPill(
                        label: 'IRS Forms',
                        selected: false,
                        onTap: () => Get.toNamed(AppRoutes.irsForms),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    height: 46,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TextField(
                        onChanged: (v) => c.run(() => c.query = v),
                        style: pjs(size: 14, color: const Color(0xFF111827)),
                        decoration: InputDecoration.collapsed(
                          hintText: 'Search your documents...',
                          hintStyle: pjs(
                            size: 13.5,
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (final cat in list) ...[
                    GestureDetector(
                      onTap: () => Get.toNamed(
                        AppRoutes.pdfs,
                        arguments: {'title': cat.$1, 'subtitle': cat.$2},
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 15,
                        ),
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
                            Image.asset(
                              'assets/images/3d file folder icon illustraction image.png',
                              width: 36,
                              height: 36,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.folder_rounded,
                                size: 32,
                                color: Color(0xFFF59E0B),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cat.$1,
                                    style: pjs(
                                      size: 15,
                                      weight: FontWeight.w700,
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    cat.$2,
                                    style: pjs(
                                      size: 12,
                                      weight: FontWeight.w400,
                                      color: const Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              cat.$3,
                              style: pjs(
                                size: 13,
                                weight: FontWeight.w600,
                                color: const Color(0xFF168DB3),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.chevron_right_rounded,
                              size: 18,
                              color: Color(0xFF168DB3),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
