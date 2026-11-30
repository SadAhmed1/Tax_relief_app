import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/fax_detail_parts.dart';
import 'components/fax_form_preview_card.dart';

class PreviewFaxScreen extends StatelessWidget {
  const PreviewFaxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
            children: [
              Row(
                children: [
                  const CircularBackButton(),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Preview & Edit',
                      style: pjs(
                          size: 18,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827)),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined,
                        color: Color(0xFF111827)),
                    onPressed: () => Get.toNamed(AppRoutes.pdfEditor),
                  ),
                  IconButton(
                    icon: const Icon(Icons.sync_rounded,
                        color: Color(0xFF111827)),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const FaxFormPreviewCard(),
              const SizedBox(height: 14),
              Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text('1 / 8',
                      style: pjs(
                          size: 11.5,
                          weight: FontWeight.w600,
                          color: Colors.white)),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.96),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FaxToolBtn(
                        icon: Icons.text_fields_rounded,
                        label: 'Text',
                        onTap: () => Get.toNamed(AppRoutes.pdfEditor)),
                    FaxToolBtn(
                        icon: Icons.edit_outlined,
                        label: 'Highlight',
                        onTap: () => Get.toNamed(AppRoutes.pdfEditor)),
                    FaxToolBtn(
                        icon: Icons.draw_outlined,
                        label: 'Sign',
                        onTap: () => Get.toNamed(AppRoutes.pdfEditor)),
                    FaxToolBtn(
                        icon: Icons.more_horiz_rounded,
                        label: 'More',
                        onTap: () => Get.toNamed(AppRoutes.pdfEditor)),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              PrimaryButton(
                text: 'Continue',
                onPressed: () =>
                    Get.toNamed(AppRoutes.addFaxDetails, arguments: args),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
