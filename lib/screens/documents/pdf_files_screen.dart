import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/confirm_dialog.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/documents_banner_card.dart';
import 'pdf_files_screen_controller.dart';

class PdfFilesScreen extends StatelessWidget {
  const PdfFilesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;
    final title = args is Map && args['title'] is String
        ? args['title'] as String
        : 'Income Documents';
    final subtitle = args is Map && args['subtitle'] is String
        ? args['subtitle'] as String
        : 'Salary slips, income statements';

    return GetBuilder<PdfFilesScreenController>(
      init: PdfFilesScreenController(title),
      builder: (c) {
        final items = c.filtered;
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
                          title,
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
                  const SizedBox(height: 16),
                  DocumentsHeroBanner(
                    title: 'Upload Your Documents',
                    subtitle: 'Securely store your important tax files.',
                    buttonLabel: 'Upload Document',
                    onPressed: () => Get.toNamed(AppRoutes.uploadDocument),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/3d file folder icon illustraction image.png',
                          width: 34,
                          height: 34,
                          fit: BoxFit.contain,
                          errorBuilder: (_, _, _) => const Icon(
                            Icons.folder_rounded,
                            size: 30,
                            color: Color(0xFFF59E0B),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: pjs(
                                  size: 15,
                                  weight: FontWeight.w700,
                                  color: const Color(0xFF111827),
                                ),
                              ),
                              Text(
                                subtitle,
                                style: pjs(
                                  size: 12,
                                  weight: FontWeight.w400,
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 46,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search_rounded,
                            size: 18, color: Color(0xFF9CA3AF)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            onChanged: c.setQuery,
                            style: pjs(
                                size: 13.5, color: const Color(0xFF111827)),
                            decoration: InputDecoration(
                              isDense: true,
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              hintText: 'Search Category',
                              hintStyle: pjs(
                                  size: 13.5, color: const Color(0xFF9CA3AF)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  for (int i = 0; i < items.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    PdfAssetRowCard(
                      name: items[i].name,
                      meta: items[i].dateLabel,
                      onTap: () => Get.toNamed(
                        AppRoutes.pdfEditor,
                        arguments: {
                          'documentId': items[i].id,
                          'title': items[i].name,
                        },
                      ),
                      onMore: () async {
                        final ok = await showConfirmDialog(
                          context,
                          title: 'Delete document?',
                          message:
                              '“${items[i].name}” will be permanently removed.',
                          confirmLabel: 'Delete',
                          icon: Icons.delete_outline_rounded,
                        );
                        if (ok) await c.deleteDoc(items[i]);
                      },
                    ),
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
