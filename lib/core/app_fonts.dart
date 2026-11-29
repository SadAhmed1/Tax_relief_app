import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppFonts {
  AppFonts._();

  static const String fontFamilyPlayfair = 'Playfair Display';

  // Welcome Screen Hero Title 1: "Take a breath."
  static TextStyle welcomeTitleNormal({Color? color}) {
    return GoogleFonts.playfairDisplay(
      fontSize: 40,
      fontWeight: FontWeight.w600,
      fontStyle: FontStyle.normal,
      height: 36.58 / 40.0, // 0.9145
      letterSpacing: -0.77,
      color: color ?? AppColors.textPrimary,
    );
  }

  // Welcome Screen Hero Title 2: "You're in a safe space."
  static TextStyle welcomeTitleItalic({Color? color}) {
    return GoogleFonts.playfairDisplay(
      fontSize: 40,
      fontWeight: FontWeight.w600,
      fontStyle: FontStyle.italic,
      height: 36.58 / 40.0, // 0.9145
      letterSpacing: -0.77,
      color: color ?? AppColors.textPrimary,
    );
  }

  // Standard Playfair text style generator
  static TextStyle playfair({
    double fontSize = 28,
    FontWeight fontWeight = FontWeight.w600,
    FontStyle fontStyle = FontStyle.normal,
    double? height,
    double? letterSpacing,
    Color? color,
  }) {
    return GoogleFonts.playfairDisplay(
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      height: height,
      letterSpacing: letterSpacing,
      color: color ?? AppColors.textPrimary,
    );
  }
}
