import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import 'login_screen_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginScreenController>(
      init: LoginScreenController(),
      builder: (c) {
        return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                const AppLogo(width: 165, height: 55),
                const SizedBox(height: 38),
                const Text(
                  'WELCOME BACK',
                  style: AppTextStyles.eyebrow,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Log in to TaxRelief',
                  style: AppTextStyles.heading1,
                ),
                const SizedBox(height: 32),
                AppTextField(
                  label: 'Email Address',
                  hintText: 'Enter Your Email',
                  controller: c.emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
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
                    onPressed: () {
                      c.run(() {
                        c.obscurePassword = !c.obscurePassword;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.forgotPassword),
                    child: Text(
                      'Forgot password?',
                      style: AppTextStyles.link.copyWith(
                        color: const Color(0xFF0B57CF),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  text: 'Log In',
                  isLoading: c.isLoading,
                  onPressed: () => c.login(context),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: AppTextStyles.bodyMedium,
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.offNamed(AppRoutes.createAccount);
                      },
                      child: Text(
                        'Register',
                        style: AppTextStyles.linkBold.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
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
