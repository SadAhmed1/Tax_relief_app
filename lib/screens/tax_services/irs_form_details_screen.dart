import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/feedback.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/tax_service_tiles.dart';

class IrsFormDetailsScreen extends StatelessWidget {
  final String formName;

  const IrsFormDetailsScreen({super.key, this.formName = 'Form 1040'});

  @override
  Widget build(BuildContext context) {
    final code = formName.replaceFirst('Form ', '');
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
            children: [
              Row(
                children: [
                  CircularBackButton(onPressed: () => Get.back()),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      formName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: pjs(
                        size: 18,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 54, vertical: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5EAEE),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Container(
                  height: 228,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        code,
                        style: pjs(
                          size: 20,
                          weight: FontWeight.w800,
                          color: const Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'U.S. Individual Income Tax Return 2026',
                        style: pjs(
                          size: 8.5,
                          weight: FontWeight.w400,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                      const SizedBox(height: 10),
                      for (int i = 0; i < 9; i++)
                        Container(
                          height: 5,
                          margin: const EdgeInsets.only(bottom: 7),
                          width: i % 3 == 2 ? 120 : double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5EAF0),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'U.S. Individual Income Tax Return',
                style: pjs(
                  size: 19,
                  weight: FontWeight.w800,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Use $formName to file your annual federal income tax return. Includes income, deductions, credits and refund or amount owed.',
                style: pjs(
                  size: 13.5,
                  weight: FontWeight.w400,
                  color: const Color(0xFF6B7280),
                  height: 20 / 13.5,
                ),
              ),
              const SizedBox(height: 18),
              const ServiceInfoGrid(items: [
                ('Revision', '2026'),
                ('Pages', '2'),
                ('Size', '212 KB'),
              ]),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: () => Get.toNamed(AppRoutes.pdfEditor),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF111827),
                          side: const BorderSide(color: Color(0xFFE5E7EB)),
                          shape: const StadiumBorder(),
                        ),
                        icon: const Icon(Icons.visibility_outlined, size: 17),
                        label: Text(
                          'Preview',
                          style: pjs(
                            size: 14,
                            weight: FontWeight.w600,
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () => showInfoSnack(
                          context,
                          '$formName saved to My Documents.',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF18191E),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: const StadiumBorder(),
                        ),
                        icon: const Icon(Icons.download_rounded, size: 17),
                        label: Text(
                          'Download PDF',
                          style: pjs(
                            size: 14,
                            weight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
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
