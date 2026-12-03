import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/app_assets.dart';
import '../../../data/session_controller.dart';
import '../../ai_chat/ai_chat_widgets.dart';

class ProfilePremiumBanner extends StatelessWidget {
  final VoidCallback? onManage;

  const ProfilePremiumBanner({super.key, this.onManage});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SessionController>(
      init: SessionController.to,
      builder: (s) {
        final sub = s.subscription;
        final title = sub.isActivePremium
            ? '${sub.planName} · Active'
            : 'Premium Monthly · Active';
        final subtitle = sub.renewsAt != null
            ? 'Renews ${sub.renewsAt}'
            : 'Renews Dec 16, 2026';
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF18191E),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Image.asset(
                AppAssets.subscriptionImage,
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: pjs(
                        size: 14,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: pjs(
                        size: 12,
                        weight: FontWeight.w400,
                        color: const Color(0xFF9396A0),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onManage,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Manage',
                    style: pjs(
                      size: 12,
                      weight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
