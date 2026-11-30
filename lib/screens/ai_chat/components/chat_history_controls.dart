import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';
import '../ai_text_styles.dart';

class HistorySearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  const HistorySearchField({
    super.key,
    required this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded,
              size: 22, color: Color(0xFF9CA3AF)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: pjs(
                size: 14,
                weight: FontWeight.w400,
                color: const Color(0xFF111827),
              ),
              decoration: InputDecoration.collapsed(
                hintText: 'Search conversations...',
                hintStyle: pjs(
                  size: 14,
                  weight: FontWeight.w400,
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HistoryFilterChips extends StatelessWidget {
  final List<String> labels;
  final int selected;
  final ValueChanged<int>? onSelected;

  const HistoryFilterChips({
    super.key,
    required this.labels,
    required this.selected,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: labels.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final on = index == selected;
          return GestureDetector(
            onTap: () => onSelected?.call(index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: on
                    ? const Color(0xFF1E1F24)
                    : Colors.white.withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(9999),
              ),
              child: Text(
                labels[index],
                style: pjs(
                  size: 13,
                  weight: on ? FontWeight.w600 : FontWeight.w400,
                  color: on ? Colors.white : const Color(0xFF374151),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class DeleteOlderChatsTile extends StatelessWidget {
  final VoidCallback? onTap;

  const DeleteOlderChatsTile({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.backgroundMint.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.delete_outline_rounded,
                size: 22, color: Color(0xFFEF4444)),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Delete older chats',
                  style: pjs(
                    size: 14,
                    weight: FontWeight.w700,
                    color: const Color(0xFFEF4444),
                  ),
                ),
                Text(
                  'Manage your chat history',
                  style: pjs(
                    size: 12,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
