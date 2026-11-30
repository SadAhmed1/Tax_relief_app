import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import 'components/phone_input_field.dart';
import 'create_account_screen_controller.dart';

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CreateAccountScreenController>(
      init: CreateAccountScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const AppLogo(width: 165, height: 55),
                    const SizedBox(height: 24),
                    const Text('GET STARTED', style: AppTextStyles.eyebrow),
                    const SizedBox(height: 4),
                    const Text(
                      'Create your account',
                      style: AppTextStyles.heading1,
                    ),
                    const SizedBox(height: 24),
                    AppTextField(
                      label: 'Full Name',
                      hintText: 'Enter Your Full Name',
                      controller: c.nameController,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: 'Email Address',
                      hintText: 'Enter Your Email',
                      controller: c.emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    PhoneInputField(
                      controller: c.phoneController,
                      selectedCountryCode: c.selectedCountryCode,
                      onCountryCodeChanged: (code) {
                        if (code != null) {
                          c.run(() => c.selectedCountryCode = code);
                        }
                      },
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: 'Password',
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
                        onPressed: () =>
                            c.run(() => c.obscurePassword = !c.obscurePassword),
                      ),
                    ),
                    const SizedBox(height: 16),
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
                        onPressed: () => c.run(
                          () => c.obscureConfirmPassword =
                              !c.obscureConfirmPassword,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      text: 'Create Account',
                      isLoading: c.isLoading,
                      onPressed: () => c.register(context),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.offNamed(AppRoutes.login),
                          child: Text(
                            'Log in',
                            style: AppTextStyles.linkBold.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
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
