import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/common_widgets.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/tax_service_banner_card.dart';
import 'tax_services_screen_controller.dart';

class TaxServicesScreen extends StatelessWidget {
  const TaxServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaxServicesScreenController>(
      init: TaxServicesScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              bottom: false,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: AppLogo(width: 140, height: 46),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Tax Services',
                    style: pjs(
                      size: 26,
                      weight: FontWeight.w800,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Access official tax services and\nresources.',
                    style: pjs(
                      size: 14,
                      weight: FontWeight.w400,
                      color: const Color(0xFF6B7280),
                      height: 20 / 14,
                    ),
                  ),
                  const SizedBox(height: 22),
                  ServiceBannerCard(
                    leading: const IrsBadge(),
                    title: 'IRS Services',
                    subtitle: 'Get federal tax information and services.',
                    onTap: () => Get.toNamed(AppRoutes.irsServices),
                  ),
                  const SizedBox(height: 14),
                  ServiceBannerCard(
                    leading: const IrsBadge(),
                    title: 'IRS Payments',
                    subtitle: 'Pay Your Tax Online',
                    onTap: () => Get.toNamed(AppRoutes.paymentPortal),
                  ),
                  const SizedBox(height: 14),
                  ServiceBannerCard(
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F6F9),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.location_on,
                        size: 22,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    title: 'State Tax Agencies',
                    subtitle:
                        "Find your state's tax agency and contact details.",
                    onTap: () => Get.toNamed(AppRoutes.stateAgency),
                  ),
                  const SizedBox(height: 14),
                  ServiceBannerCard(
                    leading: SizedBox(
                      width: 56,
                      height: 36,
                      child: Image.asset(
                        'assets/images/figma/2ab2ebae-idme-badge-logo-on-white-1-1.png',
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => const IdMeTextBadge(),
                      ),
                    ),
                    title: 'ID.me Account',
                    subtitle: 'Create or access your ID.me account.',
                    onTap: () => Get.toNamed(AppRoutes.idmeAccount),
                  ),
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
              if (index == 2) {
                Get.toNamed(AppRoutes.aiChat);
                return;
              }
              if (index == 3) {
                Get.toNamed(AppRoutes.documents);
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
