import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/documents_banner_card.dart';
import 'components/documents_parts.dart';
import 'documents_screen_controller.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DocumentsScreenController>(
      init: DocumentsScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              bottom: false,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
                children: [
                  Text(
                    'Documents',
                    style: pjs(
                      size: 24,
                      weight: FontWeight.w800,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DocumentsHeroBanner(
                    title: 'Send a Fax',
                    subtitle:
                        'Send IRS forms or PDF documents via fax quickly and securely.',
                    buttonLabel: 'Send Fax',
                    onPressed: () => Get.toNamed(AppRoutes.sendFax),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Uploads',
                        style: pjs(
                          size: 17,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.toNamed(AppRoutes.categories),
                        child: Text(
                          'See All',
                          style: pjs(
                            size: 13,
                            weight: FontWeight.w500,
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      DocTabPill(
                        label: 'My Documents',
                        selected: c.tabIndex == 0,
                        onTap: () => c.run(() => c.tabIndex = 0),
                      ),
                      const SizedBox(width: 10),
                      DocTabPill(
                        label: 'IRS Forms',
                        selected: c.tabIndex == 1,
                        onTap: () => Get.toNamed(AppRoutes.irsForms),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (c.documents.isEmpty)
                    EmptyDocsState(
                      onUpload: () => Get.toNamed(AppRoutes.uploadDocument),
                    )
                  else ...[
                    for (int i = 0; i < c.documents.length; i++) ...[
                      if (i > 0) const SizedBox(height: 10),
                      PdfAssetRowCard(
                        name: c.documents[i].name,
                        meta: c.documents[i].dateLabel,
                        onTap: () => Get.toNamed(
                          AppRoutes.pdfEditor,
                          arguments: c.documents[i],
                        ),
                        onMore: () => showDocumentActionsSheet(
                          context,
                          c.documents[i],
                          () => c.deleteDoc(c.documents[i]),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () => Get.toNamed(AppRoutes.uploadDocument),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF168DB3),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          'Upload Documents',
                          style: pjs(
                            size: 14,
                            weight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: c.navIndex,
            onTap: (index) {
              if (index == 0) {
                Get.offNamed(AppRoutes.home);
                return;
              }
              if (index == 1) {
                Get.toNamed(AppRoutes.taxServices);
                return;
              }
              if (index == 2) {
                Get.toNamed(AppRoutes.aiChat);
                return;
              }
              if (index == 4) {
                Get.toNamed(AppRoutes.profile);
                return;
              }
              c.run(() => c.navIndex = index);
            },
          ),
        );
      },
    );
  }
}
