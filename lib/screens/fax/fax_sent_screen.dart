import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';

class FaxSentScreen extends StatelessWidget {
  const FaxSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments is Map ? Get.arguments as Map : const {};
    final recipient = args['recipient']?.toString() ?? 'IRS Tax Center';
    final fax = args['faxNumber']?.toString() ?? '1-855-215-1627';
    final doc = args['documentTitle']?.toString() ?? 'Tax_Return_2024.pdf';

    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
            children: [
              Row(
                children: [
                  const CircularBackButton(),
                  const SizedBox(width: 16),
                  Text(
                    'Fax Sent',
                    style: pjs(
                        size: 18,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827)),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Center(
                child: Image.asset(
                  'assets/images/success icon image.png',
                  width: 96,
                  height: 96,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => const Icon(
                      Icons.check_circle_rounded,
                      size: 80,
                      color: Color(0xFF0E7490)),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Fax Sent Successfully!',
                textAlign: TextAlign.center,
                style: pjs(
                    size: 22,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827)),
              ),
              const SizedBox(height: 8),
              Text(
                'Your fax has been sent to\n$fax',
                textAlign: TextAlign.center,
                style: pjs(
                    size: 13.5,
                    color: const Color(0xFF6B7280),
                    height: 20 / 13.5),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _KvBlock('RECIPIENT', recipient),
                    const Divider(height: 20, color: Color(0xFFEEF2F6)),
                    _KvBlock('FAX NUMBER', fax),
                    const Divider(height: 20, color: Color(0xFFEEF2F6)),
                    _KvBlock('DOCUMENT', doc),
                    const Divider(height: 20, color: Color(0xFFEEF2F6)),
                    const _KvBlock('SENT ON', 'Apr 15, 2026 · 10:24 AM'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton(
                onPressed: () => Get.offNamed(AppRoutes.faxHistory),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFF111827), width: 1.2),
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  'View History',
                  style: pjs(
                      size: 15,
                      weight: FontWeight.w600,
                      color: const Color(0xFF111827)),
                ),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                text: 'Send Another Fax',
                showArrow: false,
                onPressed: () => Get.offNamed(AppRoutes.sendFax),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KvBlock extends StatelessWidget {
  final String k;
  final String v;

  const _KvBlock(this.k, this.v);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          k,
          style: pjs(
              size: 10.5,
              weight: FontWeight.w600,
              color: const Color(0xFF9CA3AF),
              letterSpacing: 0.7),
        ),
        const SizedBox(height: 4),
        Text(
          v,
          style: pjs(
              size: 14,
              weight: FontWeight.w700,
              color: const Color(0xFF111827)),
        ),
      ],
    );
  }
}
