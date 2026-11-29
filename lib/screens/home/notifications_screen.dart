import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';

enum NotificationCategory { subscription, fax, updates }

class NotificationModel {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final NotificationCategory category;
  final String title;
  final String description;
  final String time;
  bool isUnread;

  NotificationModel({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.category,
    required this.title,
    required this.description,
    required this.time,
    this.isUnread = false,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _selectedFilterIndex = 0;

  final List<NotificationModel> _notifications = [
    NotificationModel(
      icon: Icons.hourglass_top_rounded,
      iconBg: const Color(0xFFFEF3C7),
      iconColor: AppColors.warning,
      category: NotificationCategory.subscription,
      title: 'Free trial ends in 2 hours',
      description: 'Upgrade to keep unlimited AI answers.',
      time: '2 min',
      isUnread: true,
    ),
    NotificationModel(
      icon: Icons.print_rounded,
      iconBg: const Color(0xFFFEE2E2),
      iconColor: AppColors.error,
      category: NotificationCategory.fax,
      title: 'Fax failed: Form 4868',
      description: 'The line was busy. Tap to retry.',
      time: '1 h',
      isUnread: true,
    ),
    NotificationModel(
      icon: Icons.check_rounded,
      iconBg: const Color(0xFFD1FAE5),
      iconColor: AppColors.success,
      category: NotificationCategory.fax,
      title: 'Fax delivered: W-9 Request',
      description: 'All 6 pages were delivered.',
      time: 'Yesterday',
    ),
    NotificationModel(
      icon: Icons.workspace_premium_rounded,
      iconBg: const Color(0xFFEDE9FE),
      iconColor: Colors.purple,
      category: NotificationCategory.subscription,
      title: 'Subscription renews in 3 days',
      description: 'Premium Monthly · \$14.99 on Dec 16.',
      time: '2 days',
    ),
    NotificationModel(
      icon: Icons.credit_card_rounded,
      iconBg: const Color(0xFFE0F7FA),
      iconColor: AppColors.primary,
      category: NotificationCategory.subscription,
      title: 'Payment received',
      description: 'Thanks! Your Premium plan is active.',
      time: 'Nov 16',
    ),
    NotificationModel(
      icon: Icons.article_outlined,
      iconBg: const Color(0xFFE0F7FA),
      iconColor: AppColors.primary,
      category: NotificationCategory.updates,
      title: 'New tax guide available',
      description: 'Check out our updated tax guide for 2026.',
      time: 'Nov 14',
    ),
    NotificationModel(
      icon: Icons.notifications_none_rounded,
      iconBg: const Color(0xFFF3F4F6),
      iconColor: AppColors.textSecondary,
      category: NotificationCategory.updates,
      title: 'App update 1.2',
      description: 'Faster fax sending and a new documents screen.',
      time: 'Nov 11',
    ),
  ];

  List<NotificationModel> get _visibleNotifications {
    if (_selectedFilterIndex == 0) return _notifications;
    return _notifications
        .where((n) => n.category.index == _selectedFilterIndex - 1)
        .toList();
  }

  void _markAllAsRead() {
    setState(() {
      for (final notification in _notifications) {
        notification.isUnread = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleNotifications;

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
                    const Expanded(
                      child: Text(
                        'Notifications',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Notification settings',
                      onPressed: () => Navigator.of(context).pushNamed(
                        AppRoutes.notificationSettings,
                      ),
                      padding: EdgeInsets.zero,
                      constraints:
                          const BoxConstraints.tightFor(width: 40, height: 40),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.backgroundWhite,
                        foregroundColor: AppColors.textPrimary,
                      ),
                      icon: const Icon(Icons.settings_outlined, size: 20),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Filter chips
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: FilterChipRow(
                  labels: const ['All', 'Subscription', 'Fax', 'Updates'],
                  selectedIndex: _selectedFilterIndex,
                  onSelected: (idx) {
                    setState(() {
                      _selectedFilterIndex = idx;
                    });
                  },
                ),
              ),
              const SizedBox(height: 16),
              // List of notifications
              Expanded(
                child: visible.isEmpty
                    ? Center(
                        child: Text(
                          'No notifications here yet.',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        itemCount: visible.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          return _buildNotificationCard(visible[index]);
                        },
                      ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: GestureDetector(
                  onTap: _markAllAsRead,
                  child: Text(
                    'Mark all as read',
                    style: AppTextStyles.linkBold.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationCard(NotificationModel item) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: item.iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: item.iconColor, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: AppTextStyles.labelMedium.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    if (item.isUnread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.time,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
