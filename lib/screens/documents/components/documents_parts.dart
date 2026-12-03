import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/content_models.dart';
import '../../../routes.dart';
import '../../ai_chat/ai_chat_widgets.dart';

void showDocumentActionsSheet(
  BuildContext context,
  DocumentModel doc,
  VoidCallback onDelete,
) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.edit_outlined),
            title: const Text('Edit PDF'),
            onTap: () {
              Get.back();
              Get.toNamed(AppRoutes.pdfEditor, arguments: doc);
            },
          ),
          ListTile(
            leading: const Icon(Icons.drive_file_rename_outline),
            title: const Text('Rename'),
            onTap: () {
              Get.back();
              Get.toNamed(AppRoutes.renameDocument, arguments: doc);
            },
          ),
          ListTile(
            leading: const Icon(Icons.print_outlined),
            title: const Text('Send Fax'),
            onTap: () {
              Get.back();
              Get.toNamed(AppRoutes.addFaxDetails, arguments: doc);
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline, color: Colors.red),
            title: const Text('Delete', style: TextStyle(color: Colors.red)),
            onTap: () {
              Get.back();
              onDelete();
            },
          ),
        ],
      ),
    ),
  );
}

class DocTabPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const DocTabPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF18191E) : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected
                ? const Color(0xFF18191E)
                : const Color(0xFFE5E7EB),
          ),
        ),
        child: Text(
          label,
          style: pjs(
            size: 13,
            weight: FontWeight.w600,
            color: selected ? Colors.white : const Color(0xFF374151),
          ),
        ),
      ),
    );
  }
}

class EmptyDocsState extends StatelessWidget {
  final VoidCallback onUpload;

  const EmptyDocsState({super.key, required this.onUpload});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          const Icon(Icons.note_add_outlined, size: 56, color: Color(0xFF94A3B8)),
          const SizedBox(height: 14),
          Text(
            'No recent files',
            style: pjs(
              size: 16,
              weight: FontWeight.w700,
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Any files you've worked with recently\nwill appear here",
            textAlign: TextAlign.center,
            style: pjs(
              size: 12.5,
              weight: FontWeight.w400,
              color: const Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: onUpload,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF168DB3),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
              shape: const StadiumBorder(),
            ),
            child: Text(
              'Upload Documents',
              style: pjs(size: 13.5, weight: FontWeight.w600, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
