import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/common_widgets.dart';
import 'ai_chat_widgets.dart';
import 'chat_conversation_screen.dart';
import 'components/ai_tool_components.dart';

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
                      onPressed: () => Get.back(),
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
                    ToolHeaderCard(
                      icon: icon,
                      heading: heading,
                      description: description,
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
                    HowItWorksList(steps: _steps),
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
                      AskRow(
                        question: questions[i],
                        onTap: () => Get.to(() => ChatConversationScreen(
                              initialMessage: questions[i],
                            )),
                      ),
                    ],
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => Get.to(() => const ChatConversationScreen(
                              initialMessage:
                                  'Help me find deductions I may be missing.',
                            )),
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
