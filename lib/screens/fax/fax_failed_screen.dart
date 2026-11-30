import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';

class FaxFailedScreen extends StatelessWidget {
  const FaxFailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 36, 22, 24),
            children: [
              Center(
                child: Container(
                  width: 82,
                  height: 82,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFDEAEA),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.highlight_off_rounded,
                      size: 38, color: Color(0xFFEF4444)),
                ),
              ),
              const SizedBox(height: 18),
              Text('Fax failed to send',
                  textAlign: TextAlign.center,
                  style: pjs(
                      size: 22,
                      weight: FontWeight.w800,
                      color: const Color(0xFF111827))),
              const SizedBox(height: 8),
              Text(
                "The recipient's line was busy after 3 attempts.\nYour document wasn't delivered.",
                textAlign: TextAlign.center,
                style: pjs(
                    size: 13.5,
                    color: const Color(0xFF6B7280),
                    height: 20 / 13.5),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    _Row('Recipient', 'IRS – Austin Center'),
                    const Divider(height: 20, color: Color(0xFFEEF2F6)),
                    _Row('Fax number', '+1 (855) 215–1627'),
                    const Divider(height: 20, color: Color(0xFFEEF2F6)),
                    _Row('Document', 'Form 4868 · 4 pages'),
                    const Divider(height: 20, color: Color(0xFFEEF2F6)),
                    _Row('Attempted', 'Nov 23, 2026 · 9:14 AM'),
                    const Divider(height: 20, color: Color(0xFFEEF2F6)),
                    Row(
                      children: [
                        Text('Status',
                            style:
                                pjs(size: 13, color: const Color(0xFF6B7280))),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEE2E2),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text('• Failed',
                              style: pjs(
                                  size: 12,
                                  weight: FontWeight.w600,
                                  color: const Color(0xFFDC2626))),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              ElevatedButton.icon(
                onPressed: () => Get.offNamed(AppRoutes.sendingFax),
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text('Retry Fax',
                    style: pjs(
                        size: 15,
                        weight: FontWeight.w600,
                        color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: const Color(0xFF05060B),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: const StadiumBorder(),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => Get.offNamed(AppRoutes.addFaxDetails),
                icon: const Icon(Icons.edit_outlined, size: 17),
                label: Text('Edit Details',
                    style: pjs(
                        size: 14.5,
                        weight: FontWeight.w600,
                        color: const Color(0xFF111827))),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF111827),
                  side: const BorderSide(color: Color(0xFFE5E7EB)),
                  shape: const StadiumBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String k;
  final String v;

  const _Row(this.k, this.v);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(k, style: pjs(size: 13, color: const Color(0xFF6B7280))),
        const Spacer(),
        Text(v,
            style: pjs(
                size: 13,
                weight: FontWeight.w600,
                color: const Color(0xFF111827))),
      ],
    );
  }
}
