import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/common_widgets.dart';
import 'forgot_password_code_screen_controller.dart';

class ForgotPasswordCodeScreen extends StatelessWidget {
  const ForgotPasswordCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgotPasswordCodeScreenController>(
      init: ForgotPasswordCodeScreenController(),
      builder: (c) {
        final ss = (c.secondsLeft % 60).toString().padLeft(2, '0');
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    const CircularBackButton(),
                    const SizedBox(height: 32),
                    const Text(
                      'ACCOUNT RECOVERY',
                      style: AppTextStyles.eyebrow,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Enter the code',
                      style: AppTextStyles.heading1,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'We sent a 6-digit code to ${c.email}',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildOtpGroup(c.part1),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text(
                                  '—',
                                  style: TextStyle(
                                    fontFamily: AppTextStyles.fontFamily,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                              _buildOtpGroup(c.part2),
                            ],
                          ),
                        ),
                        Positioned.fill(
                          child: Opacity(
                            opacity: 0.0,
                            child: TextField(
                              controller: c.otpController,
                              keyboardType: TextInputType.number,
                              maxLength: 6,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              onChanged: (_) => c.update(),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                counterText: '',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Center(
                      child: GestureDetector(
                        onTap: c.secondsLeft == 0 ? () => c.resend(context) : null,
                        child: Text(
                          c.secondsLeft > 0
                              ? 'Send code again 00:$ss'
                              : 'Send code again',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: c.secondsLeft > 0
                                ? AppColors.textSecondary
                                : AppColors.primary,
                            fontWeight: c.secondsLeft > 0
                                ? FontWeight.w400
                                : FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    PrimaryButton(
                      text: 'Verify Code',
                      isLoading: c.isLoading,
                      onPressed: () => c.verifyCode(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildOtpGroup(List<String> values) {
    return Row(
      children: List.generate(values.length, (index) {
        return Container(
          width: 44,
          height: 52,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Center(
            child: Text(
              values[index],
              style: AppTextStyles.heading2,
            ),
          ),
        );
      }),
    );
  }
}
