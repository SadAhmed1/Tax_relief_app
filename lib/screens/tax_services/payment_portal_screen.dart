import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/external_launcher.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';

class PaymentPortalScreen extends StatelessWidget {
  const PaymentPortalScreen({super.key});

  static const _services = [
    ('Pay Taxes', 'https://www.irs.gov/payments'),
    ('Payment Plan', 'https://www.irs.gov/payments/online-payment-agreement-application'),
    ('Check Payment Status', 'https://www.irs.gov/payments/view-your-tax-account'),
    ('View Payment Options', 'https://www.irs.gov/payments'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
            children: [
              Row(
                children: [
                  CircularBackButton(onPressed: () => Get.back()),
                  const SizedBox(width: 16),
                  Text(
                    'IRS Payment Portal',
                    style: pjs(
                      size: 18,
                      weight: FontWeight.w700,
                      color: const Color(0xFF111827),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Center(
                child: Text(
                  'IRS',
                  style: pjs(
                    size: 32,
                    weight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Official IRS Payment Portal',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 19,
                  weight: FontWeight.w800,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Make a tax payment, set up a payment plan,\nor check your payment status.',
                textAlign: TextAlign.center,
                style: pjs(
                  size: 13,
                  weight: FontWeight.w400,
                  color: const Color(0xFF6B7280),
                  height: 19 / 13,
                ),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Popular Services:',
                      style: pjs(
                        size: 14,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          for (int i = 0; i < _services.length; i++) ...[
                            if (i > 0)
                              const Divider(
                                height: 1,
                                color: Color(0xFFEEF2F6),
                              ),
                            ListTile(
                              dense: true,
                              onTap: () =>
                                  openExternalUrl(context, _services[i].$2),
                              title: Text(
                                _services[i].$1,
                                style: pjs(
                                  size: 14,
                                  weight: FontWeight.w600,
                                  color: const Color(0xFF111827),
                                ),
                              ),
                              trailing: const Icon(
                                Icons.chevron_right_rounded,
                                size: 18,
                                color: Color(0xFF168DB3),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: () =>
                      openExternalUrl(context, 'https://www.irs.gov/payments'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF05060B),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: const StadiumBorder(),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Visit IRS Payment Portal',
                        style: pjs(
                          size: 14,
                          weight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.open_in_new_rounded, size: 16),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  "You'll be leaving TaxRelief GPT\nto access the official IRS website.",
                  textAlign: TextAlign.center,
                  style: pjs(
                    size: 12,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                    height: 17 / 12,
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
