import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/app_colors.dart';
import '../../../core/app_text_styles.dart';
import '../../../routes.dart';
import '../home_screen_controller.dart';

class AskQuestionSection extends StatelessWidget {
  const AskQuestionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.isRegistered<HomeScreenController>()
        ? Get.find<HomeScreenController>()
        : null;
    final prompts = c?.suggestions ??
        const ['How can I reduce my income tax?', 'Tax deduction?'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "WHAT'S ON YOUR MIND?",
          style: AppTextStyles.eyebrow.copyWith(
            color: AppColors.textSecondary,
            fontSize: 11,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Ask Your\nTax Question',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            height: 1.12,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Get instant answer to your tax-related questions',
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 16),
        _QuestionInputBar(
          controller: c?.questionController,
          onSubmit: () => c?.openAiChat(),
        ),
        const SizedBox(height: 12),
        _QuickPrompts(prompts: prompts, onSelect: (p) => c?.openAiChat(p)),
      ],
    );
  }
}

class _QuestionInputBar extends StatelessWidget {
  const _QuestionInputBar({this.controller, this.onSubmit});

  final TextEditingController? controller;
  final VoidCallback? onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.newChat),
            child: const Icon(Icons.add, color: AppColors.textSecondary, size: 20),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSubmit?.call(),
              style: AppTextStyles.bodyMedium,
              decoration: InputDecoration(
                hintText: 'Ask for anything',
                hintStyle: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textTertiary,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.newChat),
            child: const Icon(Icons.mic_none_rounded,
                color: AppColors.textSecondary, size: 20),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onSubmit ?? () => Get.toNamed(AppRoutes.aiChat),
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                  color: AppColors.darkCharcoal, shape: BoxShape.circle),
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickPrompts extends StatelessWidget {
  const _QuickPrompts({required this.prompts, required this.onSelect});

  final List<String> prompts;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (int i = 0; i < prompts.length; i++) ...[
                  if (i > 0) const SizedBox(width: 6),
                  GestureDetector(
                    onTap: () => onSelect(prompts[i]),
                    child: _PromptChip(
                      icon: i == 0 ? Icons.search : Icons.auto_awesome,
                      text: prompts[i],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.aiChat),
          child: Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.darkCharcoal,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.more_horiz, color: Colors.white, size: 20),
          ),
        ),
      ],
    );
  }
}

class _PromptChip extends StatelessWidget {
  const _PromptChip({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, size: 14, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(text, style: AppTextStyles.labelSmall.copyWith(color: AppColors.textPrimary)),
          ],
        ),
      );
}
