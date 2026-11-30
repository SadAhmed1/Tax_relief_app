import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_assets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/paywall_components.dart';
import 'components/paywall_footer.dart';
import 'subscription_screen_controller.dart';

class TrialExpiredScreen extends StatelessWidget {
  const TrialExpiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TrialExpiredScreenController>(
      init: TrialExpiredScreenController(),
      builder: (c) {
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF0A3342), Color(0xFF178CB2)],
              ),
            ),
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(28, 14, 28, 28),
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close_rounded,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: Image.asset(
                      AppAssets.subscriptionImage,
                      width: 68,
                      height: 56,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Your free trial has ended',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 24,
                      weight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Subscribe to keep unlimited AI tax answers, premium resources and fax sending.',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.75),
                      height: 21 / 14,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Wrap(
                        children: [
                          PaywallToggleChip(
                            label: 'Monthly',
                            active: !c.annual,
                            onTap: () => c.run(() {
                              c.annual = false;
                              c.selectedPlan = 0;
                            }),
                          ),
                          PaywallToggleChip(
                            label: 'Annual · save 17%',
                            active: c.annual,
                            onTap: () => c.run(() {
                              c.annual = true;
                              c.selectedPlan = 1;
                            }),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  PaywallPlanOption(
                    title: 'Premium Monthly',
                    subtitle: 'Billed monthly · cancel anytime',
                    price: '\$14.99',
                    selected: c.selectedPlan == 0,
                    onTap: () => c.run(() {
                      c.selectedPlan = 0;
                      c.annual = false;
                    }),
                  ),
                  const SizedBox(height: 16),
                  PaywallPlanOption(
                    title: 'Premium Annual',
                    subtitle: '\$12.50/month billed yearly',
                    price: '\$149.99',
                    selected: c.selectedPlan == 1,
                    onTap: () => c.run(() {
                      c.selectedPlan = 1;
                      c.annual = true;
                    }),
                  ),
                  const SizedBox(height: 18),
                  PaywallFeatureAndLinks(
                    onSubscribe: () => c.subscribe(context),
                    onRestore: () => c.restore(context),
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
