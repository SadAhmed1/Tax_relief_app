import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/fax_detail_parts.dart';
import 'select_document_screen_controller.dart';

class SelectDocumentScreen extends StatelessWidget {
  const SelectDocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SelectDocumentScreenController>(
      init: SelectDocumentScreenController(),
      builder: (c) {
        final items = c.filtered;
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
                children: [
                  Row(children: [
                    const CircularBackButton(),
                    const SizedBox(width: 16),
                    Text('Select Documents',
                        style: pjs(size: 18, weight: FontWeight.w700, color: const Color(0xFF111827))),
                  ]),
                  const SizedBox(height: 18),
                  Row(children: [
                    FaxTabChip(label: 'My Documents', active: c.tabIndex == 0, onTap: () => c.run(() => c.tabIndex = 0)),
                    const SizedBox(width: 10),
                    FaxTabChip(label: 'IRS Forms', active: c.tabIndex == 1, onTap: () => c.run(() => c.tabIndex = 1)),
                  ]),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 6,
                        child: Container(
                          height: 44,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.95),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.search_rounded,
                                  size: 17, color: Color(0xFF9CA3AF)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  onChanged: (v) => c.run(() => c.query = v),
                                  style: pjs(
                                      size: 12.5,
                                      color: const Color(0xFF111827)),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    filled: false,
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    hintText: 'Search your documents...',
                                    hintStyle: pjs(
                                        size: 12.5,
                                        color: const Color(0xFF9CA3AF)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 4,
                        child: Container(
                          height: 44,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.95),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  c.selectedCategory == 'All'
                                      ? 'Select Category'
                                      : c.selectedCategory,
                                  overflow: TextOverflow.ellipsis,
                                  style: pjs(
                                      size: 12, color: const Color(0xFF6B7280)),
                                ),
                              ),
                              const Icon(Icons.keyboard_arrow_down_rounded,
                                  size: 18, color: Color(0xFF6B7280)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  for (int i = 0; i < items.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () => c.run(() => c.selectedIndex = i),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 13),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            width: c.selectedIndex == i ? 1.5 : 1,
                            color: c.selectedIndex == i
                                ? const Color(0xFF168DB3)
                                : Colors.white,
                          ),
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/images/pdf file 3d icon image.png',
                              width: 34,
                              height: 34,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.picture_as_pdf_rounded,
                                size: 30,
                                color: Color(0xFFDC2626),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(items[i].name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: pjs(
                                          size: 14,
                                          weight: FontWeight.w600,
                                          color: const Color(0xFF111827))),
                                  Text(items[i].dateLabel,
                                      style: pjs(
                                          size: 11.5,
                                          color: const Color(0xFF9CA3AF))),
                                ],
                              ),
                            ),
                            Icon(
                              c.selectedIndex == i
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: c.selectedIndex == i
                                  ? const Color(0xFF168DB3)
                                  : const Color(0xFFD1D5DB),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  PrimaryButton(
                    text: 'Continue',
                    onPressed: c.chosen == null
                        ? null
                        : () => Get.toNamed(AppRoutes.previewFax, arguments: {
                              'documentId': c.chosen!.id,
                              'documentTitle': c.chosen!.name,
                            }),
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
