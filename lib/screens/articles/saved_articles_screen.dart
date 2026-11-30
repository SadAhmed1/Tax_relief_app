import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/empty_state.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/article_tile.dart';
import 'saved_articles_screen_controller.dart';

class SavedArticlesScreen extends StatelessWidget {
  const SavedArticlesScreen({super.key, this.empty = false});

  final bool empty;
  static const _filters = [
    'All',
    'Tax Basic',
    'Tax Planning',
    'Tax Deductions',
    'Tax Filing',
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SavedArticlesScreenController>(
      init: SavedArticlesScreenController(empty: empty),
      builder: (c) {
        final q = c.query.trim().toLowerCase();
        final visible = c.saved
            .where((a) => q.isEmpty || a.title.toLowerCase().contains(q))
            .toList();

        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Row(
                      children: [
                        CircularBackButton(onPressed: () => Get.back()),
                        const SizedBox(width: 16),
                        Text(
                          'Saved Articles',
                          style: pjs(
                            size: 18,
                            weight: FontWeight.w700,
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (c.saved.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Container(
                        height: 46,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(999),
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
                                onChanged: (v) => c.run(() => c.query = v),
                                style: pjs(
                                    size: 14, color: const Color(0xFF111827)),
                                decoration: InputDecoration.collapsed(
                                  hintText: 'Search',
                                  hintStyle: pjs(
                                    size: 14,
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        itemCount: _filters.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final selected = index == c.filterIndex;
                          return GestureDetector(
                            onTap: () => c.run(() => c.filterIndex = index),
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFF18191E)
                                    : Colors.white.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                _filters[index],
                                style: pjs(
                                  size: 12.5,
                                  weight: selected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: selected
                                      ? Colors.white
                                      : const Color(0xFF374151),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Expanded(
                    child: visible.isEmpty
                        ? const EmptyState(
                            icon: Icons.bookmark_border_rounded,
                            title: 'Nothing saved yet',
                            message:
                                'Tap the bookmark icon on any article to save it for later.',
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
                            itemCount: visible.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final a = visible[index];
                              return GestureDetector(
                                onTap: () => Get.toNamed(
                                  AppRoutes.articleDetails,
                                  arguments: a.title.replaceAll('\n', ' '),
                                ),
                                child: ArticleTile(
                                  category: a.category,
                                  title: a.title,
                                  readTime: a.readTime,
                                  saved: true,
                                  onToggleSave: () => c.unsaveAt(index),
                                ),
                              );
                            },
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
