import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/app_colors.dart';
import '../../../core/app_text_styles.dart';
import '../../../routes.dart';
import '../home_screen_controller.dart';

class RecentActivitiesSection extends StatelessWidget {
  const RecentActivitiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.isRegistered<HomeScreenController>()
        ? Get.find<HomeScreenController>()
        : null;
    final items = c?.recentChats ?? const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(title: 'Recent activities'),
        const SizedBox(height: 12),
        if (items.isEmpty) ...[
          const _ActivityItem(
            title: 'Income Tax Calculation',
            subtitle: "Here's how to calculate your income tax..",
            time: '26 minutes',
          ),
          const SizedBox(height: 10),
          const _ActivityItem(
            title: 'Income Tax Calculation',
            subtitle: "Here's how to calculate your income tax..",
            time: '26 minutes',
          ),
        ] else
          for (int i = 0; i < items.take(2).length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            _ActivityItem(
              chatId: items[i].id,
              title: items[i].title,
              subtitle: items[i].preview,
              time: items[i].timeLabel,
            ),
          ],
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.heading3.copyWith(fontSize: 18),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () =>
              Get.toNamed(AppRoutes.chatHistory),
          child: Text(
            'See All',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActivityItem extends StatelessWidget {
  const _ActivityItem({
    this.chatId,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  final String? chatId;
  final String title;
  final String subtitle;
  final String time;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(
        AppRoutes.chat,
        arguments: chatId != null ? {'chatId': chatId, 'title': title} : null,
      ),
      child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFE0F7FA),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.auto_awesome,
              color: AppColors.primary,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.labelMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            time,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textTertiary,
              fontSize: 11,
            ),
          ),
        ],
      ),
      ),
    );
  }
}
