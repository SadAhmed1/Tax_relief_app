import 'package:flutter/material.dart';

import '../../../core/app_assets.dart';
import '../../ai_chat/ai_chat_widgets.dart';

class ServiceBannerCard extends StatelessWidget {
  final Widget leading;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ServiceBannerCard({
    super.key,
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0F172A).withValues(alpha: 0.05),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(width: 56, child: Center(child: leading)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: pjs(
                      size: 16,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: pjs(
                      size: 12.5,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                      height: 17 / 12.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: Color(0xFF9CA3AF),
            ),
          ],
        ),
      ),
    );
  }
}

class IrsBadge extends StatelessWidget {
  final double width;
  final double height;

  const IrsBadge({
    super.key,
    this.width = 56,
    this.height = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.irsLogo,
      width: width,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => Text(
        'IRS',
        style: pjs(
          size: 20,
          weight: FontWeight.w800,
          color: const Color(0xFF0C4A6E),
        ),
      ),
    );
  }
}

class IdMeTextBadge extends StatelessWidget {
  const IdMeTextBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'ID.me',
      style: pjs(
        size: 16,
        weight: FontWeight.w800,
        color: const Color(0xFF111827),
      ),
    );
  }
}
