import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/app_colors.dart';
import '../../../core/app_text_styles.dart';
import '../../../routes.dart';
import '../../../widgets/filter_chip_row.dart';
import '../home_screen_controller.dart';

class TaxResourcesSection extends StatelessWidget {
  const TaxResourcesSection({
    super.key,
    required this.selectedFilterIndex,
    required this.onFilterSelected,
  });

  final int selectedFilterIndex;
  final ValueChanged<int> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final c = Get.isRegistered<HomeScreenController>()
        ? Get.find<HomeScreenController>()
        : null;
    final items = c?.articles ?? const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Tax Resources',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.heading3.copyWith(fontSize: 18),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.articles),
              child: Text(
                'See All',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        FilterChipRow(
          labels: const [
            'All',
            'Tax Basic',
            'Tax Planning',
            'Tax Deductions',
            'Tax Filing',
          ],
          selectedIndex: selectedFilterIndex,
          onSelected: onFilterSelected,
        ),
        const SizedBox(height: 16),
        if (items.isEmpty) ...[
          const _ArticleCard(
            category: 'Tax Basics',
            title: 'Top Tax Deductions\nYou Should Know',
            readTime: 'Tax Deductions · 7 min read',
            imageAsset:
                'assets/images/figma/46de0492-person-reading-an-open-islamic-holy-book.jpg',
          ),
          const SizedBox(height: 12),
          const _ArticleCard(
            category: 'Tax Basics',
            title: 'Top Tax Deductions\nYou Should Know',
            readTime: 'Tax Deductions · 7 min read',
            imageAsset:
                'assets/images/figma/46de0492-person-reading-an-open-islamic-holy-book.jpg',
          ),
        ] else
          for (int i = 0; i < items.take(2).length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            _ArticleCard(
              category: items[i].category,
              title: items[i].title,
              readTime: items[i].readTime,
              imageAsset:
                  'assets/images/figma/46de0492-person-reading-an-open-islamic-holy-book.jpg',
            ),
          ],
      ],
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({
    required this.category,
    required this.title,
    required this.readTime,
    required this.imageAsset,
  });

  final String category;
  final String title;
  final String readTime;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.articleDetails),
      child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              imageAsset,
              width: 66,
              height: 66,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 66,
                height: 66,
                color: const Color(0xFFE0F7FA),
                child: const Icon(Icons.article, color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: AppTextStyles.labelMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  readTime,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}
