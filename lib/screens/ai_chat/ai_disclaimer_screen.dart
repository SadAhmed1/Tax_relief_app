import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import 'ai_chat_widgets.dart';
import 'ai_disclaimer_screen_controller.dart';
import 'components/disclaimer_content.dart';

class AiDisclaimerScreen extends StatelessWidget {
  const AiDisclaimerScreen({super.key});

  static const _points = [
    (
      Icons.help_outline_rounded,
      'Not professional advice',
      'Answers are general guidance, not legal, financial or tax advice.',
    ),
    (
      Icons.check_rounded,
      'Double-check important decisions',
      'Confirm with a licensed tax professional or the IRS.',
    ),
    (
      Icons.shield_outlined,
      'Keep sensitive info private',
      'Never share your SSN, bank or card numbers in chat.',
    ),
    (
      Icons.access_time_rounded,
      'Rules change',
      'Tax laws change and your situation may differ.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AiDisclaimerScreenController>(
      init: AiDisclaimerScreenController(),
      builder: (c) {
        return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    CircularBackButton(
                      backgroundColor: Colors.white.withValues(alpha: 0.75),
                      iconColor: const Color(0xFF111827),
                      onPressed: () => Get.back(),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'AI Tax Assistant',
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(26, 24, 26, 24),
                  children: [
                    const DisclaimerHero(),
                    const SizedBox(height: 22),
                    const DisclaimerPointsCard(points: _points),
                    const SizedBox(height: 18),
                    GestureDetector(
                      onTap: () => c.run(() => c.agreed = !c.agreed),
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: c.agreed
                                  ? AppColors.primary
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: c.agreed
                                    ? AppColors.primary
                                    : const Color(0xFFD1D5DB),
                              ),
                            ),
                            child: c.agreed
                                ? const Icon(Icons.check_rounded,
                                    size: 15, color: Colors.white)
                                : null,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'I understand and agree to the AI Disclaimer',
                              style: pjs(
                                size: 13.5,
                                weight: FontWeight.w400,
                                color: const Color(0xFF111827),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: c.agreed && !c.isLoading
                            ? c.acceptAndContinue
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E1F24),
                          disabledBackgroundColor: const Color(0xFF9CA3AF),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Start Chatting',
                              style: pjs(
                                size: 15,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_rounded,
                                size: 18, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.terms),
                        child: Text(
                          'Read full disclaimer',
                          style: pjs(
                            size: 13.5,
                            weight: FontWeight.w600,
                            color: AppColors.primary,
                          ).copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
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
