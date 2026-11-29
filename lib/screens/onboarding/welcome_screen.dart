import 'package:flutter/material.dart';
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
                          const SizedBox(height: 12),
                          const AppLogo(width: 197, height: 66),
                          const Spacer(),
                          const SizedBox(height: 16),
                          // Tilted asset image cards collage
                          SizedBox(
                            height: 220,
                            width: double.infinity,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Left card (tilted left)
                                Positioned(
                                  left: 12,
                                  top: 24,
                                  child: Transform.rotate(
                                    angle: -0.10,
                                    child: _buildCollageCard(
                                      width: 125,
                                      height: 160,
                                      assetPath: AppAssets.welcomeCard1,
                                    ),
                                  ),
                                ),
                                // Right card (tilted right)
                                Positioned(
                                  right: 12,
                                  top: 24,
                                  child: Transform.rotate(
                                    angle: 0.10,
                                    child: _buildCollageCard(
                                      width: 125,
                                      height: 160,
                                      assetPath: AppAssets.welcomeCard3,
                                    ),
                                  ),
                                ),
                                // Center featured card
                                Positioned(
                                  top: 0,
                                  child: _buildCollageCard(
                                    width: 155,
                                    height: 195,
                                    assetPath: AppAssets.welcomeCard2,
                                    borderWidth: 4,
                                    elevation: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          const SizedBox(height: 20),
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
                          const SizedBox(height: 16),
                          Text(
                            'TaxRelief AI guides your filing, discovers hidden deductions, and keeps every document organized and stress-free.',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const Spacer(),
                          const SizedBox(height: 24),
                          PrimaryButton(
                            text: 'Get Started',
                            onPressed: () {
                              Navigator.of(context)
                                  .pushNamed(AppRoutes.createAccount);
                            },
                          ),
                          const SizedBox(height: 16),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushNamed(AppRoutes.login);
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                'I already have an account',
                                style: AppTextStyles.labelMedium.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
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
