import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/common_widgets.dart';
import 'reset_password_screen_controller.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return GetBuilder<ResetPasswordScreenController>(
      init: ResetPasswordScreenController(),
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
                  'Reset Password',
                  style: AppTextStyles.heading1,
                ),
                const SizedBox(height: 8),
                Text(
                  'Choose a new password you will remember.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 32),
                AppTextField(
                  label: 'New Password',
                  hintText: '*******',
                  controller: c.passwordController,
                  obscureText: c.obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      c.obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.textTertiary,
                    ),
                    onPressed: () {
                      c.run(() {
                        c.obscurePassword = !c.obscurePassword;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 20),
                AppTextField(
                  label: 'Confirm Password',
                  hintText: '*******',
                  controller: c.confirmPasswordController,
                  obscureText: c.obscureConfirmPassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      c.obscureConfirmPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.textTertiary,
                    ),
                    onPressed: () {
                      c.run(() {
                        c.obscureConfirmPassword = !c.obscureConfirmPassword;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  text: 'Save Changes',
                  isLoading: c.isLoading,
                  onPressed: () => c.saveChanges(context),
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
