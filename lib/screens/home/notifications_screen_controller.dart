import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../data/services/content_service.dart';
import '../../data/session_controller.dart';
import 'components/notification_tile.dart';

class NotificationsScreenController extends GetxController {
  int selectedFilterIndex = 0;
  bool isLoading = false;

  final List<NotificationModel> notifications = [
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

  @override
  void onInit() {
    super.onInit();
    if (SessionController.to.isLoggedIn) {
      loadNotifications();
    }
  }

  Future<void> loadNotifications() async {
    isLoading = true;
    update();
    try {
      final list = await ContentService.listNotifications();
      if (list.isNotEmpty) {
        notifications
          ..clear()
          ..addAll(list.map(_mapItem));
      }
    } catch (_) {
    } finally {
      isLoading = false;
      update();
    }
  }

  NotificationModel _mapItem(dynamic item) {
    final type = item.type.toString().toLowerCase();
    final cat = type.contains('fax')
        ? NotificationCategory.fax
        : type.contains('sub') || type.contains('bill')
            ? NotificationCategory.subscription
            : NotificationCategory.updates;
    return NotificationModel(
      id: item.id,
      icon: cat == NotificationCategory.fax
          ? Icons.print_rounded
          : cat == NotificationCategory.subscription
              ? Icons.workspace_premium_rounded
              : Icons.notifications_none_rounded,
      iconBg: cat == NotificationCategory.fax
          ? const Color(0xFFD1FAE5)
          : cat == NotificationCategory.subscription
              ? const Color(0xFFFEF3C7)
              : const Color(0xFFE0F7FA),
      iconColor: cat == NotificationCategory.fax
          ? AppColors.success
          : cat == NotificationCategory.subscription
              ? AppColors.warning
              : AppColors.primary,
      category: cat,
      title: item.title,
      description: item.body,
      time: item.timeLabel,
      isUnread: !item.isRead,
    );
  }

  List<NotificationModel> get visibleNotifications {
    if (selectedFilterIndex == 0) return notifications;
    return notifications
        .where((n) => n.category.index == selectedFilterIndex - 1)
        .toList();
  }

  void selectFilter(int index) {
    selectedFilterIndex = index;
    update();
  }

  Future<void> markOneRead(NotificationModel item) async {
    if (item.isUnread) {
      item.isUnread = false;
      if (SessionController.to.unreadNotifications > 0) {
        SessionController.to.unreadNotifications--;
        SessionController.to.update();
      }
      update();
    }
    if (item.id != null && SessionController.to.isLoggedIn) {
      try {
        await ContentService.markNotificationRead(item.id!);
      } catch (_) {}
    }
  }

  Future<void> markAllAsRead() async {
    for (final notification in notifications) {
      notification.isUnread = false;
    }
    SessionController.to.unreadNotifications = 0;
    SessionController.to.update();
    update();
    if (SessionController.to.isLoggedIn) {
      try {
        await ContentService.markAllNotificationsRead();
      } catch (_) {}
    }
  }
}
