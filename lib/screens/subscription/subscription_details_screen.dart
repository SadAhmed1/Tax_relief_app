import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/confirm_dialog.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/subscription_details_parts.dart';
import 'subscription_details_screen_controller.dart';

class SubscriptionDetailsScreen extends StatelessWidget {
  const SubscriptionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SubscriptionDetailsController>(
      init: SubscriptionDetailsController(),
      builder: (c) {
        return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(28, 12, 28, 28),
            children: [
              Row(
                children: [
                  CircularBackButton(
                    backgroundColor: Colors.white,
                    iconColor: const Color(0xFF111827),
                    onPressed: () => Get.back(),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Text(
                      'My Subscription',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: inter(
                        size: 18,
                        weight: FontWeight.w600,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const SubscriptionPlanBanner(),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
                child: const Column(
                  children: [
                    SubscriptionKvRow(label: 'Started', value: 'Nov 16, 2026'),
                    Divider(height: 1, color: Color(0xFFEEF2F6)),
                    SubscriptionKvRow(
                      label: 'Next billing',
                      value: 'Dec 16, 2026',
                    ),
                    Divider(height: 1, color: Color(0xFFEEF2F6)),
                    SubscriptionKvRow(label: 'Auto-renew', value: 'On'),
                    Divider(height: 1, color: Color(0xFFEEF2F6)),
                    SubscriptionKvRow(
                      label: 'Billed through',
                      value: 'App Store',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 52,
                child: OutlinedButton(
                  onPressed: () => Get.toNamed(AppRoutes.subscription),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    'Change Plan',
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w600,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                height: 52,
                child: OutlinedButton(
                  onPressed: () async {
                    final ok = await showConfirmDialog(
                      context,
                      title: 'Cancel subscription?',
                      message:
                          'You will keep Premium benefits until your current period ends.',
                      confirmLabel: 'Cancel Plan',
                      icon: Icons.cancel_outlined,
                    );
                    if (ok && context.mounted) await c.cancel(context);
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFFCA5A5)),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    'Cancel Subscription',
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w600,
                      color: const Color(0xFFEF4444),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Subscriptions are managed by the App Store. Cancelling opens your App Store subscription settings. You keep Premium until the end of the paid period.',
                style: pjs(
                  size: 12,
                  weight: FontWeight.w400,
                  color: const Color(0xFF64748B),
                  height: 18 / 12,
                ),
              ),
              const SizedBox(height: 18),
              Center(
                child: GestureDetector(
                  onTap: () => c.restore(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.refresh_rounded,
                        size: 16,
                        color: Color(0xFF168DB3),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Restore Purchases',
                        style: pjs(
                          size: 14,
                          weight: FontWeight.w600,
                          color: const Color(0xFF168DB3),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
      },
    );
  }
}
