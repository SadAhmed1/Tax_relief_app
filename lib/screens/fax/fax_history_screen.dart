import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/empty_state.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/fax_history_card.dart';
import 'fax_history_screen_controller.dart';

class FaxHistoryScreen extends StatelessWidget {
  const FaxHistoryScreen({super.key, this.empty = false});

  final bool empty;
  static const _filters = ['All', 'Sending', 'Delivered', 'Failed'];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FaxHistoryScreenController>(
      init: FaxHistoryScreenController(empty: empty),
      builder: (c) {
        final list = c.visible;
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
                          'Fax History',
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
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      itemCount: _filters.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final selected = index == c.filterIndex;
                        return GestureDetector(
                          onTap: () {
                            c.run(() => c.filterIndex = index);
                            c.loadFaxes();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFF18191E)
                                  : Colors.white.withValues(alpha: 0.92),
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
                    child: list.isEmpty
                        ? const EmptyState(
                            icon: Icons.print_outlined,
                            title: 'No faxes yet',
                            message:
                                'Your sent and received faxes will appear here.',
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
                            itemCount: list.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final f = list[index];
                              return FaxHistoryCard(
                                fax: f,
                                onTap: () => Get.toNamed(
                                  AppRoutes.faxDetails,
                                  arguments: f,
                                ),
                                onRetry: () => c.retryFax(context, f),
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
