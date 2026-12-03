import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/external_launcher.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/state_agency_parts.dart';
import 'state_agency_screens_controller.dart';

class StateAgencyDetailsScreen extends StatelessWidget {
  final String state;

  const StateAgencyDetailsScreen({super.key, this.state = 'California'});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.isRegistered<StateAgencySelectScreenController>()
        ? Get.find<StateAgencySelectScreenController>()
        : null;
    final info = ctrl?.states.firstWhere(
          (s) => s.name == state,
          orElse: () => StateAgencySelectScreenController.lookup(state),
        ) ??
        StateAgencySelectScreenController.lookup(state);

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
                  Expanded(
                    child: Text(
                      state,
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
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF0A3B4C), Color(0xFF168DB3)],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.apartment_rounded,
                        size: 24,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            info.agency,
                            style: pjs(
                              size: 17,
                              weight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'State of $state · Income tax',
                            style: pjs(
                              size: 12.5,
                              weight: FontWeight.w400,
                              color: Colors.white.withValues(alpha: 0.78),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
                child: Column(
                  children: [
                    AgencyInfoRow(icon: Icons.phone_outlined, label: 'Phone', value: info.phone),
                    const Divider(height: 1, color: Color(0xFFEEF2F6)),
                    AgencyInfoRow(icon: Icons.language_rounded, label: 'Website', value: info.website),
                    const Divider(height: 1, color: Color(0xFFEEF2F6)),
                    AgencyInfoRow(icon: Icons.location_on_outlined, label: 'Address', value: info.address),
                    const Divider(height: 1, color: Color(0xFFEEF2F6)),
                    AgencyInfoRow(icon: Icons.access_time_rounded, label: 'Hours', value: info.hours),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () => dialPhone(context, info.phone),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF18191E),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: const StadiumBorder(),
                        ),
                        icon: const Icon(Icons.phone_outlined, size: 16),
                        label: Text(
                          'Call Agency',
                          style: pjs(
                            size: 13.5,
                            weight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: () => openExternalUrl(
                          context,
                          info.website.startsWith('http')
                              ? info.website
                              : 'https://${info.website}',
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF111827),
                          side: const BorderSide(color: Color(0xFFE5E7EB)),
                          shape: const StadiumBorder(),
                        ),
                        icon: const Icon(Icons.language_rounded, size: 16),
                        label: Text(
                          'Visit Website',
                          style: pjs(
                            size: 13.5,
                            weight: FontWeight.w600,
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const AgencyFooterNote(),
            ],
          ),
        ),
      ),
    );
  }
}
