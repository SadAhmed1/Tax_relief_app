import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../widgets/common_widgets.dart';
import 'ai_chat_widgets.dart';
import 'chat_conversation_screen.dart';

class AiToolScreen extends StatelessWidget {
  final String title;
  final String heading;
  final String description;
  final IconData icon;
  final List<String> questions;

  const AiToolScreen({
    super.key,
    this.title = 'Deduction Finder',
    this.heading = 'Find write-offs you may be missing',
    this.description =
        'Answer a few quick questions and the AI lists deductions and credits that may apply to you.',
    this.icon = Icons.sell_outlined,
    this.questions = const [
      'Can I deduct my home office?',
      'What can a freelancer write off?',
      'Do I qualify for the Child Tax Credit?',
    ],
  });

  static const _steps = [
    ('Tell us about your work', 'Employee, self-employed or both.'),
    ('Add your main expenses', 'Home office, mileage, education and more.'),
    ('Get your deduction list', 'With plain-English notes for each one.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    CircularBackButton(
                      backgroundColor: Colors.white.withValues(alpha: 0.75),
                      iconColor: const Color(0xFF111827),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      title,
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF11566B), Color(0xFF1F8FB0)],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(icon,
                                size: 26, color: AppColors.primary),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            heading,
                            style: pjs(
                              size: 21,
                              weight: FontWeight.w800,
                              color: Colors.white,
                              height: 28 / 21,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            description,
                            style: pjs(
                              size: 13,
                              weight: FontWeight.w400,
                              color: Colors.white.withValues(alpha: 0.9),
                              height: 20 / 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'HOW IT WORKS',
                      style: pjs(
                        size: 11,
                        weight: FontWeight.w700,
                        color: const Color(0xFF9CA3AF),
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.94),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          for (var i = 0; i < _steps.length; i++) ...[
                            if (i > 0)
                              const Divider(
                                height: 1,
                                color: Color(0xFFEFF2F5),
                              ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 34,
                                    height: 34,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFE0F7FA),
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '${i + 1}',
                                      style: pjs(
                                        size: 13,
                                        weight: FontWeight.w700,
                                        color: const Color(0xFF0E7490),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _steps[i].$1,
                                          style: pjs(
                                            size: 14.5,
                                            weight: FontWeight.w700,
                                            color: const Color(0xFF111827),
                                          ),
                                        ),
                                        Text(
                                          _steps[i].$2,
                                          style: pjs(
                                            size: 12,
                                            weight: FontWeight.w400,
                                            color: const Color(0xFF6B7280),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'TRY ASKING',
                      style: pjs(
                        size: 11,
                        weight: FontWeight.w700,
                        color: const Color(0xFF9CA3AF),
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    for (var i = 0; i < questions.length; i++) ...[
                      if (i > 0) const SizedBox(height: 8),
                      _AskRow(
                        question: questions[i],
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => ChatConversationScreen(
                              initialMessage: questions[i],
                            ),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const ChatConversationScreen(
                              initialMessage:
                                  'Help me find deductions I may be missing.',
                            ),
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E1F24),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Start $title',
                              style: pjs(
                                size: 15,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_rounded,
                                size: 18, color: Colors.white),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Uses 1 credit per message · General guidance, not professional advice.',
                      textAlign: TextAlign.center,
                      style: pjs(
                        size: 10.5,
                        weight: FontWeight.w400,
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AskRow extends StatelessWidget {
  final String question;
  final VoidCallback? onTap;

  const _AskRow({required this.question, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            const Icon(Icons.auto_awesome,
                size: 16, color: Color(0xFF0E7490)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                question,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: pjs(
                  size: 13.5,
                  weight: FontWeight.w500,
                  color: const Color(0xFF111827),
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                size: 20, color: const Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}
