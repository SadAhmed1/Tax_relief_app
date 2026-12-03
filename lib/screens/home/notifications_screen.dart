import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/app_text_styles.dart';
import '../../routes.dart';
import '../../widgets/common_widgets.dart';
import 'components/notification_tile.dart';
import 'notifications_screen_controller.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationsScreenController>(
      init: NotificationsScreenController(),
      builder: (c) {
        final visible = c.visibleNotifications;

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
                          onPressed: () =>
                              Get.toNamed(AppRoutes.notificationSettings),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints.tightFor(
                            width: 44,
                            height: 44,
                          ),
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: FilterChipRow(
                      labels: const ['All', 'Subscription', 'Fax', 'Updates'],
                      selectedIndex: c.selectedFilterIndex,
                      onSelected: c.selectFilter,
                    ),
                  ),
                  const SizedBox(height: 16),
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
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final item = visible[index];
                              return GestureDetector(
                                onTap: () => c.markOneRead(item),
                                child: NotificationCard(item: item),
                              );
                            },
                          ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: GestureDetector(
                      onTap: c.markAllAsRead,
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
      },
    );
  }
}
