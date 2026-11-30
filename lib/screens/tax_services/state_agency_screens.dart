import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/state_agency_parts.dart';
import 'state_agency_screens_controller.dart';

export 'state_agency_details_screen.dart';

class StateAgencySelectScreen extends StatelessWidget {
  const StateAgencySelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StateAgencySelectScreenController>(
      init: StateAgencySelectScreenController(),
      builder: (c) {
        final q = c.query.trim().toLowerCase();
        final matched = c.states
            .where((s) => q.isEmpty || s.name.toLowerCase().contains(q))
            .toList();
        final all = c.states.where((s) => !matched.take(3).contains(s)).toList();

        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
                children: [
                  Row(
                    children: [
                      const CircularBackButton(),
                      const SizedBox(width: 16),
                      Text(
                        'State Tax Agency',
                        style: pjs(
                          size: 18,
                          weight: FontWeight.w700,
                          color: const Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Find your state agency',
                    style: pjs(
                      size: 22,
                      weight: FontWeight.w800,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Choose your state to see its tax agency, phone number and website.',
                    style: pjs(
                      size: 13.5,
                      weight: FontWeight.w400,
                      color: const Color(0xFF475569),
                      height: 19 / 13.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: const Color(0xFF168DB3),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search_rounded,
                            size: 19, color: Color(0xFF94A3B8)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            onChanged: (v) => c.run(() => c.query = v),
                            style: pjs(
                                size: 14, color: const Color(0xFF111827)),
                            decoration: InputDecoration.collapsed(
                              hintText: 'Search your state...',
                              hintStyle: pjs(
                                size: 14,
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (matched.isNotEmpty)
                    _StateCard(
                      children: [
                        for (int i = 0; i < matched.take(3).length; i++) ...[
                          if (i > 0)
                            const Divider(
                                height: 1, color: Color(0xFFEEF2F6)),
                          StateBadgeRow(
                            code: matched[i].code,
                            name: matched[i].name,
                            selected: c.selected == matched[i].name,
                            onTap: () {
                              c.run(() => c.selected = matched[i].name);
                              Get.toNamed(
                                AppRoutes.stateAgencyDetails,
                                arguments: matched[i].name,
                              );
                            },
                          ),
                        ],
                      ],
                    ),
                  const SizedBox(height: 18),
                  Text(
                    'ALL STATES',
                    style: pjs(
                      size: 11,
                      weight: FontWeight.w700,
                      color: const Color(0xFF94A3B8),
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _StateCard(
                    children: [
                      for (int i = 0; i < all.length; i++) ...[
                        if (i > 0)
                          const Divider(height: 1, color: Color(0xFFEEF2F6)),
                        StateBadgeRow(
                          code: all[i].code,
                          name: all[i].name,
                          selected: false,
                          showCode: false,
                          onTap: () {
                            c.run(() => c.selected = all[i].name);
                            Get.toNamed(
                              AppRoutes.stateAgencyDetails,
                              arguments: all[i].name,
                            );
                          },
                        ),
                      ],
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

class _StateCard extends StatelessWidget {
  final List<Widget> children;

  const _StateCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}
