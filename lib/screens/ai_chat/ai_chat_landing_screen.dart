import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/sky_gradient_background.dart';
import 'ai_chat_landing_screen_controller.dart';
import 'ai_chat_widgets.dart';
import 'chat_conversation_screen.dart';
import 'chat_history_screen.dart';
import 'components/ai_landing_components.dart';
import 'new_chat_screen.dart';

class AiChatLandingScreen extends StatelessWidget {
  const AiChatLandingScreen({super.key});

  static const _recent = [
    ('Income Tax Calculation', 'Here’s how to calculate your income tax..'),
    ('Income Tax Calculation', 'Here’s how to calculate your income tax..'),
    ('Income Tax Calculation', 'Here’s how to calculate your income tax..'),
  ];

  static const _tools = [
    (Icons.sell_outlined, 'Deduction Finder', 'Write-offs, credits &\ndeductions'),
    (Icons.description_outlined, 'Document Summary', 'W-2, 1099, receipts & forms'),
    (Icons.light_mode_outlined, 'Tax Strategy', 'Year-end planning & savings'),
    (Icons.calculate_outlined, 'Filing Assistant', 'Step-by-step bracket guide'),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AiChatLandingScreenController>(
      init: AiChatLandingScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppLogo(width: 123, height: 41),
                        CreditPill(credits: 234),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(18, 24, 18, 24),
                      children: [
                        Text(
                          'Tell Us Your Tax Problem?',
                          textAlign: TextAlign.center,
                          style: manrope(
                            size: 23,
                            weight: FontWeight.w700,
                            color: Colors.black,
                            height: 34 / 23,
                            letterSpacing: -0.575,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Describe your tax concerns, and our\nAI assistant will help you find the right guidance.',
                          textAlign: TextAlign.center,
                          style: inter(
                            size: 12.5,
                            weight: FontWeight.w400,
                            color: const Color(0xFF979797),
                            height: 19 / 12.5,
                            letterSpacing: 0.313,
                          ),
                        ),
                        const SizedBox(height: 36),
                        NewChatButton(
                          onTap: () => Get.to(() => const NewChatScreen()),
                        ),
                        const SizedBox(height: 19),
                        Row(
                          children: [
                            Text(
                              'Recent activities',
                              style: pjs(
                                size: 15,
                                weight: FontWeight.w700,
                                color: const Color(0xFF111827),
                                height: 22 / 15,
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () =>
                                  Get.to(() => const ChatHistoryScreen()),
                              child: Text(
                                'See All',
                                style: pjs(
                                  size: 12,
                                  weight: FontWeight.w600,
                                  color: const Color(0xFF6B7280),
                                  height: 18 / 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        for (var i = 0; i < _recent.length; i++) ...[
                          if (i > 0) const SizedBox(height: 10),
                          ActivityCard(
                            title: _recent[i].$1,
                            subtitle: _recent[i].$2,
                            onTap: () =>
                                Get.to(() => const ChatConversationScreen()),
                          ),
                        ],
                        const SizedBox(height: 19),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ToolCard(
                                icon: _tools[0].$1,
                                title: _tools[0].$2,
                                subtitle: _tools[0].$3,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ToolCard(
                                icon: _tools[1].$1,
                                title: _tools[1].$2,
                                subtitle: _tools[1].$3,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ToolCard(
                                icon: _tools[2].$1,
                                title: _tools[2].$2,
                                subtitle: _tools[2].$3,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ToolCard(
                                icon: _tools[3].$1,
                                title: _tools[3].$2,
                                subtitle: _tools[3].$3,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: c.navIndex,
            onTap: c.setNavIndex,
          ),
        );
      },
    );
  }
}
