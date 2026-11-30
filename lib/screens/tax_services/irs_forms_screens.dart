import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/irs_form_card.dart';
import 'irs_forms_screens_controller.dart';

class IrsFormsScreen extends StatelessWidget {
  const IrsFormsScreen({super.key});

  static const _filters = ['Popular', 'Individual', 'Business', 'Payments'];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IrsFormsScreenController>(
      init: IrsFormsScreenController(),
      builder: (c) {
        final q = c.query.trim().toLowerCase();
        final visible = c.forms
            .where((f) =>
                q.isEmpty ||
                f.title.toLowerCase().contains(q) ||
                f.code.toLowerCase().contains(q) ||
                f.description.toLowerCase().contains(q))
            .toList();

        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Row(
                      children: [
                        CircularBackButton(onPressed: () => Get.back()),
                        const SizedBox(width: 16),
                        Text(
                          'IRS Forms',
                          style: pjs(
                            size: 18,
                            weight: FontWeight.w700,
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search_rounded,
                            size: 18,
                            color: Color(0xFF94A3B8),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              onChanged: (v) => c.run(() => c.query = v),
                              style: pjs(
                                  size: 14, color: const Color(0xFF111827)),
                              decoration: InputDecoration.collapsed(
                                hintText: 'Search by name or form number',
                                hintStyle: pjs(
                                  size: 13.5,
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      itemCount: _filters.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final selected = index == c.filter;
                        return GestureDetector(
                          onTap: () {
                            c.run(() => c.filter = index);
                            c.loadForms();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFF18191E)
                                  : Colors.white.withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              _filters[index],
                              style: pjs(
                                size: 12.5,
                                weight: selected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFF374151),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 14),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final f = visible[index];
                        return IrsFormCard(
                          form: f,
                          isSaved: c.savedCodes.contains(f.code),
                          onTap: () => Get.toNamed(
                            AppRoutes.irsFormDetails,
                            arguments: f.title,
                          ),
                          onSave: () => c.saveForm(context, f),
                        );
                      },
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
