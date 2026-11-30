import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../data/services/auth_service.dart';
import '../../routes.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/ui_kit.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/profile_tile.dart';
import 'profile_screen_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _items = [
    (Icons.lock_outline, 'Change Password', AppRoutes.changePassword),
    (Icons.description_outlined, 'Saved Articles', AppRoutes.savedArticles),
    (Icons.print_outlined, 'Fax History', AppRoutes.faxHistory),
    (Icons.workspace_premium_outlined, 'Subscription', AppRoutes.subscription),
    (Icons.help_outline, 'Help & FAQs', AppRoutes.helpFaq),
    (Icons.support_outlined, 'Contact Support', AppRoutes.contactSupport),
    (Icons.smart_toy_outlined, 'AI Disclaimer', AppRoutes.aiDisclaimer),
    (Icons.shield_outlined, 'Data & Privacy', AppRoutes.dataPrivacy),
    (Icons.article_outlined, 'Terms & Conditions', AppRoutes.terms),
  ];

  Future<void> _logout(BuildContext context) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Log out?',
      message: 'You can sign back in any time with your email and password.',
      confirmLabel: 'Log Out',
      icon: Icons.logout_rounded,
      accent: AppColors.primary,
    );
    if (!ok) return;
    await AuthService.logout();
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileScreenController>(
      init: ProfileScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              bottom: false,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(28, 12, 28, 24),
                children: [
                  Text(
                    'Profile',
                    style: pjs(
                      size: 22,
                      weight: FontWeight.w800,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ProfileHeaderCard(
                    onTap: () => Get.toNamed(AppRoutes.editProfile),
                  ),
                  const SizedBox(height: 14),
                  ProfilePremiumBanner(
                    onManage: () => Get.toNamed(AppRoutes.subscriptionDetails),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0F172A).withValues(alpha: 0.05),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        for (int i = 0; i < _items.length; i++) ...[
                          ProfileMenuRow(
                            icon: _items[i].$1,
                            title: _items[i].$2,
                            onTap: () => Get.toNamed(_items[i].$3),
                          ),
                          if (i < _items.length - 1)
                            const Divider(height: 1, color: Color(0xFFEEF2F6)),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0F172A).withValues(alpha: 0.05),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ProfileMenuRow(
                      icon: Icons.logout_rounded,
                      title: 'Log Out',
                      destructive: true,
                      onTap: () => _logout(context),
                    ),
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
              if (index == 1) {
                Get.toNamed(AppRoutes.taxServices);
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
              c.setNavIndex(index);
            },
          ),
        );
      },
    );
  }
}
