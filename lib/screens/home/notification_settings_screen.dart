import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/common_widgets.dart';
import 'components/setting_switch_item.dart';
import 'notification_settings_screen_controller.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationSettingsScreenController>(
      init: NotificationSettingsScreenController(),
      builder: (c) {
        return Scaffold(
          body: SkyGradientBackground(
            child: SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        CircularBackButton(),
                        SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            'Notification Settings',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      children: [
                        Text(
                          'PUSH NOTIFICATIONS',
                          style: AppTextStyles.eyebrow.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.backgroundWhite,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              SettingSwitchItem(
                                title: 'Fax updates',
                                subtitle: 'Sent, delivered and failed faxes.',
                                value: c.faxUpdates,
                                onChanged: (v) =>
                                    c.run(() => c.faxUpdates = v),
                              ),
                              const Divider(height: 1, indent: 16, endIndent: 16),
                              SettingSwitchItem(
                                title: 'Subscription & billing',
                                subtitle: 'Trial ending, renewals and payments.',
                                value: c.subscriptionBilling,
                                onChanged: (v) =>
                                    c.run(() => c.subscriptionBilling = v),
                              ),
                              const Divider(height: 1, indent: 16, endIndent: 16),
                              SettingSwitchItem(
                                title: 'Tax deadlines',
                                subtitle: 'Reminders before key IRS dates.',
                                value: c.taxDeadlines,
                                onChanged: (v) =>
                                    c.run(() => c.taxDeadlines = v),
                              ),
                              const Divider(height: 1, indent: 16, endIndent: 16),
                              SettingSwitchItem(
                                title: 'New articles',
                                subtitle: 'When a new tax guide is published.',
                                value: c.newArticles,
                                onChanged: (v) =>
                                    c.run(() => c.newArticles = v),
                              ),
                              const Divider(height: 1, indent: 16, endIndent: 16),
                              SettingSwitchItem(
                                title: 'App updates',
                                subtitle: 'New features and improvements.',
                                value: c.appUpdates,
                                onChanged: (v) =>
                                    c.run(() => c.appUpdates = v),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'EMAIL',
                          style: AppTextStyles.eyebrow.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.backgroundWhite,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: SettingSwitchItem(
                            title: 'Marketing emails',
                            subtitle: 'Tips, tax deadlines and product news.',
                            value: c.marketingEmails,
                            onChanged: (v) =>
                                c.run(() => c.marketingEmails = v),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'You can also turn notifications off in your device settings.',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textTertiary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),
                      ],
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
