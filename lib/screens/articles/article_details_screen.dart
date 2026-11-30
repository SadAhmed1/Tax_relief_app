import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/feedback.dart';
import '../ai_chat/ai_chat_widgets.dart';

class ArticleDetailsScreen extends StatelessWidget {
  final String title;
  final String readTime;

  const ArticleDetailsScreen({
    super.key,
    this.title = 'Understanding\nIncome Tax',
    this.readTime = '5 min read',
  });

  @override
  Widget build(BuildContext context) {
    final cleanTitle =
        title == 'Understanding Tax Brackets' ? 'Understanding\nIncome Tax' : title;
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              children: [
                SizedBox(
                  height: 290,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/figma/b1428620-hands-pointing-at-laptop-screen-showing-design-p.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        Container(color: const Color(0xFF0A2540)),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.black.withValues(alpha: 0.65),
                        ],
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _OverlayCircle(
                              icon: Icons.chevron_left_rounded,
                              onTap: () => Get.back(),
                            ),
                            Row(
                              children: [
                                _OverlayCircle(
                                  icon: Icons.bookmark_border_rounded,
                                  onTap: () => showInfoSnack(
                                      context, 'Saved to your articles.'),
                                ),
                                const SizedBox(width: 8),
                                _OverlayCircle(
                                  icon: Icons.share_outlined,
                                  onTap: () => showInfoSnack(
                                      context, 'Article link copied.'),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 54),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: const Color(0xFF168DB3),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'TAX BASICS',
                            style: pjs(
                              size: 10.5,
                              weight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          cleanTitle,
                          style: pjs(
                            size: 24,
                            weight: FontWeight.w800,
                            color: Colors.white,
                            height: 30 / 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: 24,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(22, 2, 22, 36),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  cleanTitle,
                  style: pjs(
                    size: 22,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                    height: 28 / 22,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Income tax is a crucial part of the financial system in the United States. This guide will help you understand the basics of income tax, who needs to pay it, and how it works.\n\nThe U.S. uses a progressive tax system, which means your income is split into portions and each portion is taxed at a different rate. Being in a higher bracket does not mean all of your income is taxed at that rate — only the income above each threshold.',
                  style: pjs(
                    size: 14,
                    weight: FontWeight.w400,
                    color: const Color(0xFF334155),
                    height: 22 / 14,
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'What is Income Tax?',
                  style: pjs(
                    size: 17,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Income tax is a direct tax levied on the income of individuals, businesses, and organizations. In the United States, it helps fund public services and infrastructure while deductions and credits lower your taxable base.',
                  style: pjs(
                    size: 14,
                    weight: FontWeight.w400,
                    color: const Color(0xFF334155),
                    height: 22 / 14,
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _OverlayCircle extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _OverlayCircle({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.35),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20, color: Colors.white),
        ),
      );
}
