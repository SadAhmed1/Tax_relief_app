import 'package:flutter/material.dart';

/// Standard header: leading circle button, centered logo/title, trailing action.
class AiChatHeader extends StatelessWidget {
  final Widget? leading;
  final Widget? center;
  final Widget? trailing;
  final double horizontalPadding;

  const AiChatHeader({
    super.key,
    this.leading,
    this.center,
    this.trailing,
    this.horizontalPadding = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: SizedBox(
        height: 41,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (leading != null)
              Align(alignment: Alignment.centerLeft, child: leading),
            Padding(
              // Keep the centered logo clear of the leading and trailing
              // actions, which may be wider than a single circular button.
              padding: const EdgeInsets.symmetric(horizontal: 96),
              child: center,
            ),
            if (trailing != null)
              Align(alignment: Alignment.centerRight, child: trailing),
          ],
        ),
      ),
    );
  }
}
