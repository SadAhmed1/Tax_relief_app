import 'package:flutter/material.dart';

import 'ui_text.dart';

/// Floating feedback used for actions handled outside the app (calls, links,
/// downloads) so every tap gives a visible response.
void showInfoSnack(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1E1F24),
        elevation: 0,
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(9999),
        ),
        content: Text(
          message,
          style: uiText(
            size: 13,
            weight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
}
