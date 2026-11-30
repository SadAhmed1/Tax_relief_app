import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/common_widgets.dart';
import 'verify_email_screen_controller.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VerifyEmailScreenController>(
      init: VerifyEmailScreenController(),
      builder: (c) {
        final mm = (c.secondsLeft ~/ 60).toString().padLeft(2, '0');
        final ss = (c.secondsLeft % 60).toString().padLeft(2, '0');
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const CircularBackButton(),
                        const SizedBox(width: 24),
                        const Expanded(
                          child: Text(
                            'Verify your email',
                            style: AppTextStyles.heading4,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    const CircularIconBadge(
                      icon: Icons.mail_outline_rounded,
                      size: 96,
                      backgroundColor: Color(0xFFE0F7FA),
                      iconColor: AppColors.primary,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Check your inbox',
                      style: AppTextStyles.heading1,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                        children: [
                          const TextSpan(text: 'We sent a 6-digit code to '),
                          TextSpan(
                            text: c.email,
                            style: const TextStyle(color: AppColors.textPrimary),
                          ),
                          const TextSpan(
                            text: '.\nEnter it below to activate your account.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    OtpInputRow(
                      length: 6,
                      controller: c.otpController,
                      onChanged: (_) => c.update(),
                    ),
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: c.secondsLeft == 0 ? () => c.resend(context) : null,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Didn't get it? ",
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          Text(
                            c.secondsLeft > 0 ? 'Resend in $mm:$ss' : 'Resend code',
                            style: AppTextStyles.bodySmall.copyWith(
                              fontWeight: FontWeight.w700,
                              color: c.secondsLeft > 0
                                  ? AppColors.textPrimary
                                  : AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    PrimaryButton(
                      text: 'Verify Email',
                      isLoading: c.isLoading,
                      onPressed: () => c.verify(context),
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Text(
                        'Wrong email? Change it',
                        style: AppTextStyles.linkBold.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
