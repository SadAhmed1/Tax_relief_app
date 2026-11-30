import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/confirm_dialog.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/data_privacy_parts.dart';
import 'data_privacy_screen_controller.dart';

class DataPrivacyScreen extends StatelessWidget {
  const DataPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DataPrivacyScreenController>(
      init: DataPrivacyScreenController(),
      builder: (c) {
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
                        'Data & Privacy',
                        style: pjs(
                          size: 18,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const PrivacySectionLabel('PRIVACY CONTROLS'),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        PrivacyToggleRow(
                          title: 'Save chat history',
                          subtitle:
                              'Keep your AI conversations so you can continue them later.',
                          value: c.saveChatHistory,
                          onChanged: (v) =>
                              c.toggle(() => c.saveChatHistory = v),
                        ),
                        const Divider(height: 1, color: Color(0xFFEEF2F6)),
                        PrivacyToggleRow(
                          title: 'Usage analytics',
                          subtitle:
                              'Share anonymous usage data to help us improve the app.',
                          value: c.usageAnalytics,
                          onChanged: (v) =>
                              c.toggle(() => c.usageAnalytics = v),
                        ),
                        const Divider(height: 1, color: Color(0xFFEEF2F6)),
                        PrivacyToggleRow(
                          title: 'Marketing emails',
                          subtitle: 'Tips, tax deadlines and product news.',
                          value: c.marketingEmails,
                          onChanged: (v) =>
                              c.toggle(() => c.marketingEmails = v),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  const PrivacySectionLabel('YOUR DATA'),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        PrivacyActionRow(
                          icon: Icons.download_rounded,
                          label: 'Download my data',
                          onTap: () => Get.toNamed(AppRoutes.downloadData),
                        ),
                        const Divider(height: 1, color: Color(0xFFEEF2F6)),
                        PrivacyActionRow(
                          icon: Icons.chat_bubble_outline_rounded,
                          label: 'Delete all chats',
                          onTap: () async {
                            final ok = await showConfirmDialog(
                              context,
                              title: 'Delete all chats?',
                              message:
                                  'All saved AI conversations will be permanently deleted.',
                              confirmLabel: 'Delete',
                              icon: Icons.delete_outline_rounded,
                            );
                            if (ok && context.mounted) {
                              await c.deleteAllChats(context);
                            }
                          },
                        ),
                        const Divider(height: 1, color: Color(0xFFEEF2F6)),
                        PrivacyActionRow(
                          icon: Icons.description_outlined,
                          label: 'Delete all documents',
                          onTap: () async {
                            final ok = await showConfirmDialog(
                              context,
                              title: 'Delete all documents?',
                              message:
                                  'All uploaded files will be permanently deleted.',
                              confirmLabel: 'Delete',
                              icon: Icons.delete_outline_rounded,
                            );
                            if (ok && context.mounted) {
                              await c.deleteAllDocuments(context);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: PrivacyActionRow(
                      icon: Icons.delete_outline_rounded,
                      label: 'Delete Account',
                      color: const Color(0xFFDC2626),
                      onTap: () => Get.toNamed(AppRoutes.deleteAccount),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.privacy),
                        child: Text('Privacy Policy',
                            style: pjs(
                                size: 13,
                                weight: FontWeight.w500,
                                color: const Color(0xFF0E7490))),
                      ),
                      const SizedBox(width: 24),
                      GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.terms),
                        child: Text('Terms & Conditions',
                            style: pjs(
                                size: 13,
                                weight: FontWeight.w500,
                                color: const Color(0xFF0E7490))),
                      ),
                    ],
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
