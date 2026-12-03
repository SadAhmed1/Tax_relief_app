import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes.dart';
import '../../ai_chat/ai_chat_widgets.dart';

class PaywallFeatureAndLinks extends StatelessWidget {
  final VoidCallback? onSubscribe;
  final VoidCallback? onRestore;

  const PaywallFeatureAndLinks({
    super.key,
    this.onSubscribe,
    this.onRestore,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final f in const [
          'Unlimited AI tax chat',
          'Premium articles & resources',
          'Send faxes to the IRS',
        ]) ...[
          Row(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: Color(0xFF34C759),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 13,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  f,
                  style: pjs(
                    size: 14,
                    weight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
        ],
        const SizedBox(height: 4),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: onSubscribe ?? () => Get.toNamed(AppRoutes.purchaseSuccess),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF18191E),
              elevation: 0,
              shape: const StadiumBorder(),
            ),
            child: Text(
              'Subscribe Now',
              style: pjs(
                size: 14,
                weight: FontWeight.w600,
                color: const Color(0xFF18191E),
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          children: [
            GestureDetector(
              onTap: onRestore,
              child: Text(
                'Restore Purchases',
                style: pjs(size: 12, weight: FontWeight.w600, color: Colors.white),
              ),
            ),
            GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.terms),
              child: Text(
                'Terms',
                style: pjs(
                  size: 12,
                  weight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ),
            GestureDetector(
              onTap: () => Get.toNamed(AppRoutes.privacy),
              child: Text(
                'Privacy',
                style: pjs(
                  size: 12,
                  weight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
