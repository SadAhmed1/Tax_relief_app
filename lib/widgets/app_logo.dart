import 'package:flutter/material.dart';
import '../core/app_assets.dart';
import '../core/app_colors.dart';

/// App logo widget ("TaxRelief gpt.") using original asset image
class AppLogo extends StatelessWidget {
  final double width;
  final double height;

  const AppLogo({
    super.key,
    this.width = 197,
    this.height = 66,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.logo,
      width: width,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text(
            'TaxRelief',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 4),
          Text(
            'gpt.',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: AppColors.darkCharcoal,
            ),
          ),
        ],
      ),
    );
  }
}
