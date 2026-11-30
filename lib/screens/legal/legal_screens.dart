import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_fonts.dart';
import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';

const _loremParagraph =
    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.';

class LegalScreenController extends GetxController {
  final String slug;
  List<String> paragraphs = const [
    _loremParagraph,
    _loremParagraph,
    _loremParagraph,
  ];

  LegalScreenController(this.slug);

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) _load();
  }

  Future<void> _load() async {
    try {
      final body = (await ContentService.getLegalContent(slug)).trim();
      if (body.isNotEmpty) {
        paragraphs = body
            .split(RegExp(r'\n\s*\n'))
            .where((p) => p.trim().isNotEmpty)
            .toList();
        update();
      }
    } catch (_) {}
  }
}

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _LegalDocumentScreen(
        title: 'Terms & Conditions', slug: 'terms');
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _LegalDocumentScreen(title: 'Privacy Policy', slug: 'privacy');
  }
}

class _LegalDocumentScreen extends StatelessWidget {
  final String title;
  final String slug;

  const _LegalDocumentScreen({required this.title, required this.slug});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LegalScreenController>(
      tag: slug,
      init: LegalScreenController(slug),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(26, 12, 26, 28),
                children: [
                  Row(
                    children: [
                      CircularBackButton(
                        backgroundColor: Colors.white,
                        iconColor: const Color(0xFF111827),
                        onPressed: () => Get.back(),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Text(
                          title,
                          style: inter(
                            size: 18,
                            weight: FontWeight.w600,
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 21),
                  Text(
                    'Contents',
                    style: AppFonts.playfair(
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF111827),
                      letterSpacing: -0.625,
                    ),
                  ),
                  const SizedBox(height: 11),
                  for (int i = 0; i < c.paragraphs.length; i++) ...[
                    Text(
                      c.paragraphs[i],
                      style: pjs(
                        size: 14,
                        weight: FontWeight.w500,
                        color: const Color(0xFF475569),
                        height: 24 / 14,
                      ),
                    ),
                    if (i < c.paragraphs.length - 1)
                      const SizedBox(height: 15),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
