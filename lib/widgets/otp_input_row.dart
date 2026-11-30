import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';

/// OTP input boxes with optional interactive keyboard input.
class OtpInputRow extends StatelessWidget {
  final int length;
  final List<String> values;
  final int? focusedIndex;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  const OtpInputRow({
    super.key,
    this.length = 6,
    this.values = const [],
    this.focusedIndex,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final activeValues = controller != null
        ? controller!.text.split('')
        : values;
    final activeFocus = controller != null
        ? controller!.text.length.clamp(0, length - 1)
        : focusedIndex;

    final row = FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(length, (index) {
          final hasValue =
              index < activeValues.length && activeValues[index].isNotEmpty;
          final isFocused = index == activeFocus;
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
                hasValue ? activeValues[index] : '',
                style: AppTextStyles.heading2,
              ),
            ),
          );
        }),
      ),
    );

    if (controller == null) return row;

    return Stack(
      alignment: Alignment.center,
      children: [
        row,
        Positioned.fill(
          child: Opacity(
            opacity: 0.0,
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              maxLength: length,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: onChanged,
              decoration: const InputDecoration(
                border: InputBorder.none,
                counterText: '',
              ),
            ),
          ),
        ),
      ],
    );
  }
}
