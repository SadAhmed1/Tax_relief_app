import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/common_widgets.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                const SizedBox(height: 12),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: CircularBackButton(),
                ),
                const Spacer(flex: 1),
                const CircularIconBadge(
                  icon: Icons.wifi_off_rounded,
                  size: 96,
                  backgroundColor: Color(0xFFE0F7FA),
                  iconColor: AppColors.primary,
                ),
                const SizedBox(height: 24),
                const Text(
                  "You're offline",
                  style: AppTextStyles.heading2,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Check your internet connection and try again. Your documents and chats are safe.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  text: 'Try Again',
                  showArrow: false,
                  onPressed: () {
                    Get.back();
                  },
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
