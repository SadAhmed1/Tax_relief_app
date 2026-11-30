import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/common_widgets.dart';
import 'forgot_password_screen_controller.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgotPasswordScreenController>(
      init: ForgotPasswordScreenController(),
      builder: (c) {
        return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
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
                  'Forgot password?',
                  style: AppTextStyles.heading1,
                ),
                const SizedBox(height: 8),
                Text(
                  "Enter your email and we'll send you a 6-digit code.",
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 32),
                AppTextField(
                  label: 'EMAIL ADDRESS',
                  controller: c.emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  text: 'Send Code',
                  isLoading: c.isLoading,
                  onPressed: () => c.sendCode(context),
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
}
