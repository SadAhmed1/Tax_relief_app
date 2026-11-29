import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_text_styles.dart';

/// OTP input boxes (for verification screens)
class OtpInputRow extends StatelessWidget {
  final int length;
  final List<String> values;
  final int? focusedIndex;

  const OtpInputRow({
    super.key,
    this.length = 6,
    this.values = const [],
    this.focusedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(length, (index) {
        final hasValue = index < values.length && values[index].isNotEmpty;
        final isFocused = index == focusedIndex;
        return Container(
          width: 48,
          height: 56,
          margin: EdgeInsets.only(right: index < length - 1 ? 8 : 0),
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isFocused ? AppColors.primary : AppColors.border,
              width: isFocused ? 1.5 : 1,
            ),
          ),
          child: Center(
            child: Text(
              hasValue ? values[index] : '',
              style: AppTextStyles.heading2,
            ),
          ),
        );
      }),
    );
  }
}
