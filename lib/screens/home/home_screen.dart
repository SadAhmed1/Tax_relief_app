import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../routes.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/sky_gradient_background.dart';
import 'components/ask_question_section.dart';
import 'components/home_header.dart';
import 'components/recent_activities_section.dart';
import 'components/tax_resources_section.dart';
import 'components/trial_banner.dart';
import 'home_screen_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenController>(
      init: HomeScreenController(),
      builder: (c) {
        return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            controller: c.scrollController,
            primary: false,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            children: [
              const HomeHeader(),
              const SizedBox(height: 16),
              const TrialBanner(),
              const SizedBox(height: 24),
              const AskQuestionSection(),
              const SizedBox(height: 24),
              const RecentActivitiesSection(),
              const SizedBox(height: 24),
              TaxResourcesSection(
                selectedFilterIndex: c.resourceFilterIndex,
                onFilterSelected: (index) {
                  c.run(() => c.resourceFilterIndex = index);
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: c.navIndex,
        onTap: (index) {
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
