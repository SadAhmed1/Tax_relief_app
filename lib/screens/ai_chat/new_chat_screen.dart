import 'package:flutter/material.dart';

import '../../widgets/app_logo.dart';
import '../../widgets/sky_gradient_background.dart';
import 'ai_chat_widgets.dart';
import 'chat_conversation_screen.dart';
import 'chat_history_screen.dart';

class NewChatScreen extends StatefulWidget {
  const NewChatScreen({super.key});

  @override
  State<NewChatScreen> createState() => _NewChatScreenState();
}

class _NewChatScreenState extends State<NewChatScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startChat([String? message]) {
    final text = (message ?? _controller.text).trim();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChatConversationScreen(initialMessage: text),
      ),
    );
  }

  void _openHistory() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const ChatHistoryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SkyGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              AiChatHeader(
                leading: AiCircleButton(
                  icon: Icons.close_rounded,
                  onTap: () => Navigator.of(context).maybePop(),
                ),
                center: const AppLogo(width: 123, height: 41),
                trailing: AiCircleButton(
                  icon: Icons.history_rounded,
                  onTap: _openHistory,
                ),
              ),
              const SizedBox(height: 54),
              Text(
                'Hi, Kazuto! ✨',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 20,
                  weight: FontWeight.w600,
                  color: Colors.black,
                  height: 30 / 20,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'How can I assist you?',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 23,
                  weight: FontWeight.w700,
                  color: Colors.black,
                  height: 34 / 23,
                  letterSpacing: -0.575,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Your smart financial assistant is ready',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 12.5,
                  weight: FontWeight.w500,
                  color: const Color(0xFF979797),
                  height: 19 / 12.5,
                  letterSpacing: 0.313,
                ),
              ),
              const Spacer(),
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: [
                    PromptChip(
                      icon: Icons.search_rounded,
                      text: 'How can I reduce my income tax?',
                      onTap: () =>
                          _startChat('How can I reduce my income tax?'),
                    ),
                    const SizedBox(width: 8),
                    PromptChip(
                      icon: Icons.auto_awesome,
                      iconColor: const Color(0xFFF59E0B),
                      text: 'Tax deduction?',
                      onTap: () => _startChat('Tax deduction?'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              ChatComposer(
                controller: _controller,
                onSend: () => _startChat(),
                onMic: () => _showVoiceSheet(context),
                onAttach: () => _showAttachSheet(context),
                showAttach: false,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

void _showVoiceSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const VoiceInputSheet(),
  );
}

void _showAttachSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const AttachSheet(),
  );
}

/// "Add to your question" bottom sheet from the design.
class AttachSheet extends StatelessWidget {
  const AttachSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Add to your question',
                        style: pjs(
                          size: 24,
                          weight: FontWeight.w800,
                          color: const Color(0xFF111827),
                          height: 32 / 24,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Attach a document and ask the AI about it.',
                        style: pjs(
                          size: 13,
                          weight: FontWeight.w400,
                          color: const Color(0xFF6B7280),
                          height: 20 / 13,
                        ),
                      ),
                    ],
                  ),
                ),
                AiCircleButton(
                  icon: Icons.close_rounded,
                  background: const Color(0xFFF3F4F6),
                  iconColor: const Color(0xFF6B7280),
                  onTap: () => Navigator.of(context).maybePop(),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _AttachOption(
              icon: Icons.folder_outlined,
              title: 'My Documents',
              subtitle: 'Pick a file you already uploaded',
              onTap: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 10),
            _AttachOption(
              icon: Icons.image_outlined,
              title: 'Photo or screenshot',
              subtitle: 'Choose from your photo library',
              onTap: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 10),
            _AttachOption(
              icon: Icons.picture_as_pdf_outlined,
              title: 'Upload a PDF',
              subtitle: 'From Files, email or your bank app',
              onTap: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                'Hide SSN, bank and card numbers before sharing. Files are used only to answer this question. PDF, JPG or PNG up to 25 MB.',
                style: pjs(
                  size: 12,
                  weight: FontWeight.w400,
                  color: const Color(0xFFB45309),
                  height: 18 / 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttachOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _AttachOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 22, color: const Color(0xFF111827)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: pjs(
                      size: 16,
                      weight: FontWeight.w600,
                      color: const Color(0xFF111827),
                      height: 22 / 16,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: pjs(
                      size: 13,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                      height: 20 / 13,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                size: 22, color: const Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}

/// "Listening..." voice input sheet.
class VoiceInputSheet extends StatelessWidget {
  const VoiceInputSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Listening...',
              style: pjs(
                size: 24,
                weight: FontWeight.w800,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Speak your tax question clearly',
              style: pjs(
                size: 13,
                weight: FontWeight.w400,
                color: const Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 28),
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF0891B2).withValues(alpha: 0.12),
              ),
              child: Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF0891B2),
                  ),
                  child: const Icon(Icons.mic_rounded,
                      color: Colors.white, size: 30),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Tap the mic again to stop',
              style: pjs(
                size: 12,
                weight: FontWeight.w400,
                color: const Color(0xFF9CA3AF),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
