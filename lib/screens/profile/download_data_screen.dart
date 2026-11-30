import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/session_controller.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'download_data_screen_controller.dart';

class DownloadDataScreen extends StatelessWidget {
  const DownloadDataScreen({super.key});

  static const _items = [
    (Icons.chat_bubble_outline_rounded, 'AI chat history'),
    (Icons.description_outlined, 'Uploaded documents'),
    (Icons.print_outlined, 'Fax history & receipts'),
    (Icons.bookmark_border_rounded, 'Saved articles'),
    (Icons.mail_outline_rounded, 'Profile & account details'),
  ];

  @override
  Widget build(BuildContext context) {
    final email = SessionController.to.user?.email ?? 'keira@example.com';
    return GetBuilder<DownloadDataScreenController>(
      init: DownloadDataScreenController(),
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
                        'Download my data',
                        style: pjs(
                          size: 18,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Container(
                      width: 68,
                      height: 68,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE0F2FE),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.file_download_outlined,
                        size: 30,
                        color: Color(0xFF0E7490),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Get a copy of your data',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 21,
                      weight: FontWeight.w800,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "We'll prepare a ZIP file and email a secure download link to $email. It can take up to 24 hours.",
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 13.5,
                      color: const Color(0xFF6B7280),
                      height: 20 / 13.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'INCLUDED IN YOUR EXPORT',
                    style: pjs(
                      size: 11.5,
                      weight: FontWeight.w600,
                      color: const Color(0xFF6B7280),
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        for (int i = 0; i < _items.length; i++) ...[
                          if (i > 0)
                            const Divider(
                                height: 1, color: Color(0xFFEEF2F6)),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            child: Row(
                              children: [
                                Icon(_items[i].$1,
                                    size: 19,
                                    color: const Color(0xFF0E7490)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _items[i].$2,
                                    style: pjs(
                                      size: 14,
                                      weight: FontWeight.w500,
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.check_rounded,
                                  size: 18,
                                  color: Color(0xFF16A34A),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  ElevatedButton.icon(
                    onPressed: c.isLoading ? null : () => c.requestExport(context),
                    icon: const Icon(Icons.file_download_outlined, size: 18),
                    label: Text(
                      c.isLoading ? 'Requesting...' : 'Request Export',
                      style: pjs(
                        size: 15,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      backgroundColor: const Color(0xFF05060B),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: const StadiumBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'The link expires after 7 days. Only you can open it.',
                    textAlign: TextAlign.center,
                    style: pjs(
                      size: 12,
                      color: const Color(0xFF9CA3AF),
                    ),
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
