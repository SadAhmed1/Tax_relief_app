import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/feedback.dart';

Future<void> openExternalUrl(BuildContext context, String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  try {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      showInfoSnack(context, 'Unable to open $url');
    }
  } catch (_) {
    if (context.mounted) showInfoSnack(context, 'Opening $url…');
  }
}

Future<void> dialPhone(BuildContext context, String phone) async {
  final digits = phone.replaceAll(RegExp(r'[^0-9+]'), '');
  final uri = Uri.parse('tel:$digits');
  try {
    final ok = await launchUrl(uri);
    if (!ok && context.mounted) {
      showInfoSnack(context, 'Dial $phone');
    }
  } catch (_) {
    if (context.mounted) showInfoSnack(context, 'Calling $phone…');
  }
}
