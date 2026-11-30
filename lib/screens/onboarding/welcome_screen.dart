import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../core/app_fonts.dart';
import '../../core/app_text_styles.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 16),
                          const AppLogo(width: 197, height: 66),
                          const SizedBox(height: 28),
                          // Tilted asset image cards collage
                          SizedBox(
                            height: 228,
                            width: double.infinity,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Left card (tilted left)
                                Positioned(
                                  left: 16,
                                  top: 16,
                                  child: Transform.rotate(
                                    angle: -0.11,
                                    child: _buildCollageCard(
                                      width: 145,
                                      height: 185,
                                      assetPath: AppAssets.welcomeCard2,
                                    ),
                                  ),
                                ),
                                // Right card (tilted right)
                                Positioned(
                                  right: 16,
                                  top: 16,
                                  child: Transform.rotate(
                                    angle: 0.11,
                                    child: _buildCollageCard(
                                      width: 145,
                                      height: 185,
                                      assetPath: AppAssets.welcomeCard3,
                                    ),
                                  ),
                                ),
                                // Center featured card
                                Positioned(
                                  top: 6,
                                  child: _buildCollageCard(
                                    width: 174,
                                    height: 208,
                                    assetPath: AppAssets.welcomeCard1,
                                    borderWidth: 3.5,
                                    elevation: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 36),
                          // Hero Headings styled with Playfair Display (Size 40px, LineHeight 36.58px, LetterSpacing -0.77px)
                          Text(
                            'Take a breath.',
                            style: AppFonts.welcomeTitleNormal(
                              color: AppColors.textPrimary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            "You're in a safe space.",
                            style: AppFonts.welcomeTitleItalic(
                              color: AppColors.textPrimary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'TaxRelief AI guides your filing, discovers hidden deductions, and keeps every document organized and stress-free.',
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontSize: 15.5,
                              color: const Color(0xFF475569),
                              height: 1.6,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 28),
                          PrimaryButton(
                            text: 'Get Started',
                            onPressed: () {
                              Get.toNamed(AppRoutes.createAccount);
                            },
                          ),
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(AppRoutes.login);
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                'I already have an account',
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: const Color(0xFF94A3B8),
                                  fontWeight: FontWeight.w600,
                                ),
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
          ),
        ),
      ),
    );
  }

  Widget _buildCollageCard({
    required double width,
    required double height,
    required String assetPath,
    double borderWidth = 3,
    double elevation = 6,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: elevation,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          assetPath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: const Color(0xFFBAE6FD),
            child: const Icon(Icons.image, color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}
