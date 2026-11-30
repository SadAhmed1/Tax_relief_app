import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/external_launcher.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/irs_services_parts.dart';

class IrsServicesScreen extends StatelessWidget {
  const IrsServicesScreen({super.key});

  static const _lines = [
    ('Individuals', '800-829-1040', 'Mon–Fri, 7 AM – 7 PM local time'),
    ('Businesses', '800-829-4933', 'Mon–Fri, 7 AM – 7 PM local time'),
    ('Refund hotline', '800-829-1954', '24/7 automated'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(28, 12, 28, 28),
            children: [
              Row(
                children: [
                  CircularBackButton(
                    backgroundColor: Colors.white,
                    iconColor: const Color(0xFF111827),
                    onPressed: () => Get.back(),
                  ),
                  const SizedBox(width: 24),
                  Text(
                    'IRS Services',
                    style: inter(
                      size: 18,
                      weight: FontWeight.w600,
                      color: const Color(0xFF111827),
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
                    colors: [Color(0xFF0C2340), Color(0xFF1570EF)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Internal Revenue Service',
                      style: pjs(
                        size: 18,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Federal tax help for individuals',
                      style: pjs(
                        size: 13,
                        weight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const IrsDirectoryCard(lines: _lines),
              const SizedBox(height: 18),
              SizedBox(
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () => dialPhone(context, '8008291040'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF18191E),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: const StadiumBorder(),
                  ),
                  icon: const Icon(Icons.phone_outlined, size: 16),
                  label: Text(
                    'Call IRS',
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              IrsOutlineButton(
                icon: Icons.language_rounded,
                label: 'Visit IRS.gov',
                onTap: () => openExternalUrl(context, 'https://www.irs.gov'),
              ),
              const SizedBox(height: 14),
              IrsOutlineButton(
                icon: Icons.location_on_outlined,
                label: 'Find Nearby IRS Offices',
                onTap: () => Get.toNamed(AppRoutes.nearbyOffices),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
