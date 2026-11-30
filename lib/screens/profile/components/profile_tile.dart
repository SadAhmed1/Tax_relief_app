import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/session_controller.dart';
import '../../ai_chat/ai_chat_widgets.dart';

export 'profile_premium_banner.dart';

class ProfileMenuRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool destructive;
  final VoidCallback? onTap;

  const ProfileMenuRow({
    super.key,
    required this.icon,
    required this.title,
    this.destructive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor =
        destructive ? const Color(0xFFEF4444) : const Color(0xFF364153);
    final textColor =
        destructive ? const Color(0xFFEF4444) : const Color(0xFF364153);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: pjs(
                  size: 14,
                  weight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),
            if (!destructive)
              const Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: Color(0xFF94A3B8),
              ),
          ],
        ),
      ),
    );
  }
}

class ProfileHeaderCard extends StatelessWidget {
  final VoidCallback? onTap;

  const ProfileHeaderCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SessionController>(
      init: SessionController.to,
      builder: (s) {
        final name = s.user?.fullName ?? 'Keira';
        final email = s.user?.email ?? 'keira@example.com';
        final initial = s.user?.initial ?? 'K';
        return GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A).withValues(alpha: 0.05),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFFCD34D), Color(0xFFF59E0B)],
                    ),
                  ),
                  child: Text(
                    initial,
                    style: pjs(
                      size: 18,
                      weight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: pjs(
                          size: 16,
                          weight: FontWeight.w700,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        email,
                        style: pjs(
                          size: 12,
                          weight: FontWeight.w400,
                          color: const Color(0xFF8E94A0),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: Color(0xFF94A3B8),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
