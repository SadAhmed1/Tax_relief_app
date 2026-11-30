import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/faq_components.dart';
import 'help_faq_screen_controller.dart';

class HelpFaqScreen extends StatelessWidget {
  const HelpFaqScreen({super.key});

  static const _filters = ['All', 'Subscription', 'IRS', 'Fax'];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HelpFaqScreenController>(
      init: HelpFaqScreenController(),
      builder: (c) {
        final query = c.searchController.text.trim().toLowerCase();
        final filter = _filters[c.selectedFilter];
        final visible = c.faqs.where((f) {
          final matchesFilter = filter == 'All' || f.$3 == filter;
          final matchesQuery = query.isEmpty ||
              f.$1.toLowerCase().contains(query) ||
              f.$2.toLowerCase().contains(query);
          return matchesFilter && matchesQuery;
        }).toList();

        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(28, 12, 28, 24),
                children: [
                  Row(
                    children: [
                      CircularBackButton(
                        backgroundColor: Colors.white,
                        iconColor: const Color(0xFF111827),
                        onPressed: () => Get.back(),
                      ),
                      const SizedBox(width: 24),
                      Text(
                        'Help & FAQs',
                        style: inter(
                          size: 18,
                          weight: FontWeight.w600,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.search_rounded,
                          size: 18,
                          color: Color(0xFF94A3B8),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: c.searchController,
                            onChanged: (_) => c.update(),
                            style: pjs(size: 14, color: const Color(0xFF0F172A)),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              hintText: 'Search questions',
                              hintStyle: pjs(
                                size: 14,
                                color: const Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < _filters.length; i++) ...[
                          GestureDetector(
                            onTap: () => c.run(() => c.selectedFilter = i),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: c.selectedFilter == i
                                    ? const Color(0xFF18191E)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(999),
                                border: c.selectedFilter == i
                                    ? null
                                    : Border.all(
                                        color: const Color(0xFFE2E8F0),
                                      ),
                              ),
                              child: Text(
                                _filters[i],
                                style: pjs(
                                  size: 13,
                                  weight: FontWeight.w500,
                                  color: c.selectedFilter == i
                                      ? Colors.white
                                      : const Color(0xFF334155),
                                ),
                              ),
                            ),
                          ),
                          if (i < _filters.length - 1) const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  for (int i = 0; i < visible.length; i++) ...[
                    FaqTile(
                      question: visible[i].$1,
                      answer: visible[i].$2,
                      open: i == c.openIndex,
                      onTap: () =>
                          c.run(() => c.openIndex = c.openIndex == i ? -1 : i),
                    ),
                    const SizedBox(height: 12),
                  ],
                  const SizedBox(height: 6),
                  ContactSupportCard(
                    onTap: () => Get.toNamed(AppRoutes.contactSupport),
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
