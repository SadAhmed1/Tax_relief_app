import 'package:flutter/material.dart';
import '../core/app_assets.dart';
import '../core/app_colors.dart';

/// Reusable sky/cloud background. The white veil is transparent at the top so
/// the blue sky stays vivid (as in the designs) and grows towards the bottom
/// to keep content legible.
class SkyGradientBackground extends StatelessWidget {
  final Widget child;

  const SkyGradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundWhite,
        image: DecorationImage(
          image: AssetImage(AppAssets.backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: 0.0),
              Colors.white.withValues(alpha: 0.15),
              Colors.white.withValues(alpha: 0.55),
              Colors.white.withValues(alpha: 0.85),
            ],
            stops: const [0.0, 0.25, 0.55, 0.85],
          ),
        ),
        child: child,
      ),
    );
  }
}
