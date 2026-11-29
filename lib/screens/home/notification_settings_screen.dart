import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../widgets/common_widgets.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool _faxUpdates = true;
  bool _subscriptionBilling = true;
  bool _taxDeadlines = true;
  bool _newArticles = false;
  bool _appUpdates = false;
  bool _marketingEmails = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    const CircularBackButton(),
                    const SizedBox(width: 16),
                    const Text(
                      'Notification Settings',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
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
                          _buildSwitchItem(
                            title: 'Fax updates',
                            subtitle: 'Sent, delivered and failed faxes.',
                            value: _faxUpdates,
                            onChanged: (v) => setState(() => _faxUpdates = v),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _buildSwitchItem(
                            title: 'Subscription & billing',
                            subtitle: 'Trial ending, renewals and payments.',
                            value: _subscriptionBilling,
                            onChanged: (v) =>
                                setState(() => _subscriptionBilling = v),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _buildSwitchItem(
                            title: 'Tax deadlines',
                            subtitle: 'Reminders before key IRS dates.',
                            value: _taxDeadlines,
                            onChanged: (v) => setState(() => _taxDeadlines = v),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _buildSwitchItem(
                            title: 'New articles',
                            subtitle: 'When a new tax guide is published.',
                            value: _newArticles,
                            onChanged: (v) => setState(() => _newArticles = v),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),
                          _buildSwitchItem(
                            title: 'App updates',
                            subtitle: 'New features and improvements.',
                            value: _appUpdates,
                            onChanged: (v) => setState(() => _appUpdates = v),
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
                      child: _buildSwitchItem(
                        title: 'Marketing emails',
                        subtitle: 'Tips, tax deadlines and product news.',
                        value: _marketingEmails,
                        onChanged: (v) => setState(() => _marketingEmails = v),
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
  }

  Widget _buildSwitchItem({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.labelMedium),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeThumbColor: Colors.white,
            activeTrackColor: AppColors.primary,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: AppColors.border,
            trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
