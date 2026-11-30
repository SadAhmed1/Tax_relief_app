import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_assets.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/subscription_components.dart';
import 'subscription_screen_controller.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SubscriptionScreenController>(
      init: SubscriptionScreenController(),
      builder: (c) {
        final annual = c.tabIndex == 1;
        final periodLabel = annual ? 'Annual' : 'Monthly';
        final paidPrice = annual ? '\$149.99' : '\$14.99';
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF084E65), Color(0xFF2AACC3)],
              ),
            ),
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: CircularBackButton(
                      backgroundColor: Colors.white,
                      iconColor: const Color(0xFF111827),
                      onPressed: () => Get.back(),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Image.asset(
                      AppAssets.subscriptionImage,
                      width: 112,
                      height: 84,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose\nSubscription',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 32,
                      weight: FontWeight.w700,
                      color: Colors.white,
                      height: 38 / 32,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose your perfect subscription',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w400,
                      color: const Color(0xFFE8E8E8),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        SubTabButton(
                          label: 'Monthly Plan',
                          selected: !annual,
                          onTap: () => c.run(() => c.tabIndex = 0),
                        ),
                        SubTabButton(
                          label: 'Annual Plan',
                          selected: annual,
                          onTap: () => c.run(() => c.tabIndex = 1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  DarkGradientPlanCard(
                    price: '\$0.00',
                    periodLabel: periodLabel,
                    badgeLabel: periodLabel,
                    selected: c.selectedPlan == 0,
                    fillColors: const [Color(0xFF053240), Color(0xFF0A4E63)],
                    features: const [
                      '250 AI Chat',
                      'Access to Free Resources',
                    ],
                    onTap: () => c.run(() => c.selectedPlan = 0),
                  ),
                  const SizedBox(height: 20),
                  DarkGradientPlanCard(
                    price: paidPrice,
                    periodLabel: periodLabel,
                    badgeLabel: periodLabel,
                    selected: c.selectedPlan == 1,
                    fillColors: const [Color(0xFF042029), Color(0xFF042029)],
                    features: const [
                      'Unlimited AI Chat',
                      'Access to Premium Resources',
                      'Priority Support',
                    ],
                    onTap: () => c.run(() => c.selectedPlan = 1),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: c.isLoading ? null : () => c.subscribe(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        shape: const StadiumBorder(),
                      ),
                      child: Text(
                        'Subscribe Now',
                        style: pjs(
                          size: 14,
                          weight: FontWeight.w600,
                          color: Colors.black,
                        ),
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
