import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary teal/cyan palette
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryLight = Color(0xFF0EA5E9);
  static const Color primaryDark = Color(0xFF0D4F6B);
  static const Color primaryDeep = Color(0xFF083344);

  // Backgrounds
  static const Color skyBlueLight = Color(0xFF7DD3FC);
  static const Color skyBluePale = Color(0xFF9EE6F7);
  static const Color backgroundMint = Color(0xFFE0F7FA);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color backgroundGrey = Color(0xFFF9FAFB);
  static const Color surfaceLight = Color(0xFFF0F9FF);

  // Dark / Charcoal
  static const Color darkCharcoal = Color(0xFF18181B);
  static const Color darkNavy = Color(0xFF111827);
  static const Color darkGrey = Color(0xFF1F2937);
  static const Color darkCard = Color(0xFF0B1A22);
  static const Color darkSurface = Color(0xFF0B1215);

  // Text colors
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color textPlaceholder = Color(0xFF9CA3AF);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textCyan = Color(0xFF0891B2);

  // Gold / Amber
  static const Color gold = Color(0xFFEAB308);
  static const Color goldDark = Color(0xFFD97706);
  static const Color goldBrown = Color(0xFFC9A227);
  static const Color goldLight = Color(0xFFFEF3C7);

  // Status colors
  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFF22C55E);
  static const Color error = Color(0xFFEF4444);
  static const Color errorDark = Color(0xFFDC2626);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color errorBg = Color(0xFFFEF2F2);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningBg = Color(0xFFFEF3C7);
  static const Color warningBgLight = Color(0xFFFFFBEB);

  // Borders & Dividers
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFF3F4F6);
  static const Color divider = Color(0xFFE5E7EB);

  // Notification badge colors
  static const Color badgeAmber = Color(0xFFF59E0B);
  static const Color badgeRed = Color(0xFFEF4444);
  static const Color badgeGreen = Color(0xFF10B981);
  static const Color badgePurple = Color(0xFF8B5CF6);
  static const Color badgeTeal = Color(0xFF0891B2);
  static const Color badgeGrey = Color(0xFF6B7280);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryDeep, primary],
  );

  static const LinearGradient skyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [skyBlueLight, Color(0xFFE0F2FE), backgroundWhite],
  );

  static const LinearGradient darkPromoGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [darkSurface, Color(0xFF0D3B4F)],
  );

  static const LinearGradient tealCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryDark, primary],
  );
}
