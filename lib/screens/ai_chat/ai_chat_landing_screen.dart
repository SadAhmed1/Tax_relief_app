import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/sky_gradient_background.dart';
import 'ai_chat_widgets.dart';
import 'chat_conversation_screen.dart';
import 'chat_history_screen.dart';
import 'new_chat_screen.dart';

class AiChatLandingScreen extends StatefulWidget {
  const AiChatLandingScreen({super.key});

  @override
  State<AiChatLandingScreen> createState() => _AiChatLandingScreenState();
}

class _AiChatLandingScreenState extends State<AiChatLandingScreen> {
  int _navIndex = 2;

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

  void _openNewChat() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const NewChatScreen()),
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
      body: SkyGradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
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
                    _NewChatButton(onTap: _openNewChat),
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
                          onTap: _openHistory,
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
                      _ActivityCard(
                        title: _recent[i].$1,
                        subtitle: _recent[i].$2,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const ChatConversationScreen(),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 19),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _ToolCard(
                            icon: _tools[0].$1,
                            title: _tools[0].$2,
                            subtitle: _tools[0].$3,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ToolCard(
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
                          child: _ToolCard(
                            icon: _tools[2].$1,
                            title: _tools[2].$2,
                            subtitle: _tools[2].$3,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ToolCard(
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
        currentIndex: _navIndex,
        onTap: (index) => setState(() => _navIndex = index),
      ),
    );
  }
}

class _NewChatButton extends StatelessWidget {
  final VoidCallback? onTap;

  const _NewChatButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF1E1F24),
          borderRadius: BorderRadius.circular(9999),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 15,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.edit_outlined, size: 17, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              'New Chat',
              style: pjs(
                size: 14,
                weight: FontWeight.w700,
                color: Colors.white,
                height: 20 / 14,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded,
                size: 17, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _ActivityCard({
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF160C2D).withValues(alpha: 0.02),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
            BoxShadow(
              color: const Color(0xFF160C2D).withValues(alpha: 0.04),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: const Icon(Icons.auto_awesome,
                  size: 18, color: Color(0xFF3A9DBB)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: pjs(
                      size: 12.5,
                      weight: FontWeight.w800,
                      color: const Color(0xFF130E1D),
                      height: 16 / 12.5,
                    ),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: pjs(
                      size: 11,
                      weight: FontWeight.w500,
                      color: const Color(0xFF9CA3AF),
                      height: 16 / 11,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '26 minutes',
              style: pjs(
                size: 11,
                weight: FontWeight.w400,
                color: const Color(0xFF6B7280),
                height: 16 / 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToolCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _ToolCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.backgroundMint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: AppColors.primary),
          ),
          const Spacer(),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: pjs(
              size: 14,
              weight: FontWeight.w700,
              color: const Color(0xFF111827),
              height: 20 / 14,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: pjs(
              size: 11,
              weight: FontWeight.w500,
              color: const Color(0xFF6B7280),
              height: 16 / 11,
            ),
          ),
        ],
      ),
    );
  }
}
