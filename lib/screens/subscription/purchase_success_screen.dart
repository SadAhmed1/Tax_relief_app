import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';

class PurchaseSuccessScreen extends StatelessWidget {
  const PurchaseSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(28, 12, 28, 28),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircularBackButton(
                  backgroundColor: Colors.white,
                  iconColor: const Color(0xFF111827),
                  onPressed: () => Get.back(),
                ),
              ),
              const SizedBox(height: 54),
              Center(
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFEF3C7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.workspace_premium_outlined,
                    size: 40,
                    color: Color(0xFFB45309),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'You’re Premium!',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 24,
                  weight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Unlimited AI tax answers, premium articles and fax sending are now unlocked.',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 14,
                  weight: FontWeight.w400,
                  color: const Color(0xFF64748B),
                  height: 21 / 14,
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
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
                    _SuccessKvRow(label: 'Plan', value: 'Premium Monthly'),
                    Divider(height: 1, color: Color(0xFFEEF2F6)),
                    _SuccessKvRow(label: 'Price', value: '\$14.99 / month'),
                    Divider(height: 1, color: Color(0xFFEEF2F6)),
                    _SuccessKvRow(label: 'Next billing', value: 'Dec 16, 2026'),
                    Divider(height: 1, color: Color(0xFFEEF2F6)),
                    _SuccessKvRow(label: 'Billed through', value: 'App Store'),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              PrimaryButton(
                text: 'Start Exploring',
                onPressed: () => Get.offAllNamed(AppRoutes.home),
              ),
              const SizedBox(height: 18),
              Center(
                child: GestureDetector(
                  onTap: () => Get.toNamed(AppRoutes.subscriptionDetails),
                  child: Text(
                    'Manage subscription',
                    style: pjs(
                      size: 13,
                      weight: FontWeight.w600,
                      color: const Color(0xFF168DB3),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuccessKvRow extends StatelessWidget {
  final String label;
  final String value;

  const _SuccessKvRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: pjs(
                size: 14,
                weight: FontWeight.w400,
                color: const Color(0xFF64748B),
              ),
            ),
          ),
          Text(
            value,
            style: pjs(
              size: 14,
              weight: FontWeight.w600,
              color: const Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }
}
