import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/content_models.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/feedback.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/fax_detail_parts.dart';

class FaxDetailsScreen extends StatelessWidget {
  const FaxDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arg = Get.arguments;
    final fax = arg is FaxModel ? arg : null;
    final title = fax?.documentName ?? 'W-9 Request';
    final status = fax?.status ?? 'Delivered';
    final recipient = fax?.recipientName ?? 'Brightside Accounting';
    final number = fax?.faxNumber ?? '+1 (415) 555–0199';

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
                  Text('Fax Details',
                      style: pjs(
                          size: 18,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827))),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF0A3B4C), Color(0xFF168DB3)],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child:
                          const Icon(Icons.check_rounded, color: Colors.white),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(status,
                              style: pjs(
                                  size: 18,
                                  weight: FontWeight.w700,
                                  color: Colors.white)),
                          Text('$title · 6 pages',
                              style: pjs(
                                  size: 12.5,
                                  color: Colors.white.withValues(alpha: 0.8))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Status',
                        style: pjs(
                            size: 14.5,
                            weight: FontWeight.w700,
                            color: const Color(0xFF111827))),
                    const SizedBox(height: 14),
                    const FaxTimelineStep('Queued', 'Yesterday · 4:38 PM', true),
                    const FaxTimelineStep(
                        'Sending', 'Yesterday · 4:39 PM', true),
                    const FaxTimelineStep('Delivered',
                        'Yesterday · 4:40 PM · 6 of 6 pages', false),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    FaxKvRow('Recipient', recipient),
                    const Divider(height: 20, color: Color(0xFFEEF2F6)),
                    FaxKvRow('Fax number', number),
                    const Divider(height: 20, color: Color(0xFFEEF2F6)),
                    const FaxKvRow('Confirmation ID', 'FX-88421-ZQ'),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Get.toNamed(AppRoutes.pdfEditor),
                      icon: const Icon(Icons.visibility_outlined, size: 17),
                      label: Text('View Document',
                          style: pjs(
                              size: 13.5,
                              weight: FontWeight.w600,
                              color: const Color(0xFF111827))),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF111827),
                        side: const BorderSide(color: Color(0xFFE5E7EB)),
                        shape: const StadiumBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => showInfoSnack(
                          context, 'Receipt FX-88421-ZQ copied.'),
                      icon: const Icon(Icons.share_outlined, size: 17),
                      label: Text('Share Receipt',
                          style: pjs(
                              size: 13.5,
                              weight: FontWeight.w600,
                              color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        backgroundColor: const Color(0xFF05060B),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: const StadiumBorder(),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
