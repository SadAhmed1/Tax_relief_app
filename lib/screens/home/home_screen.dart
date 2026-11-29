import 'package:flutter/material.dart';

import '../../routes.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/sky_gradient_background.dart';
import 'components/ask_question_section.dart';
import 'components/home_header.dart';
import 'components/recent_activities_section.dart';
import 'components/tax_resources_section.dart';
import 'components/trial_banner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;
  int _resourceFilterIndex = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: ListView(
            controller: _scrollController,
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
                selectedFilterIndex: _resourceFilterIndex,
                onFilterSelected: (index) {
                  setState(() => _resourceFilterIndex = index);
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) {
          if (index == 2) {
            Navigator.of(context).pushNamed(AppRoutes.aiChat);
            return;
          }
          setState(() => _navIndex = index);
        },
      ),
    );
  }
}
