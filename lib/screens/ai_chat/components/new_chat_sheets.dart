import 'package:flutter/material.dart';

import 'attach_sheet.dart';
import 'voice_input_sheet.dart';

export 'attach_sheet.dart';
export 'voice_input_sheet.dart';

void showVoiceInputSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const VoiceInputSheet(),
  );
}

void showAttachSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const AttachSheet(),
  );
}
