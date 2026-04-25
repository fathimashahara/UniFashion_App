import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../widgets/bottom_nav_bar.dart';

class _Notification {
  final String id;
  final String title;
  final String body;
  final String time;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  bool isRead;

  _Notification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    this.isRead = false,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_Notification> _notifications = [
    _Notification(
      id: '1',
      title: 'Order Shipped!',
      body: 'Your order #HS-2041 is on its way. Expected delivery in 2–3 days.',
      time: 'Just now',
      icon: Icons.local_shipping_outlined,
      iconColor: Color(0xFF1565C0),
      iconBg: Color(0xFFE3F2FD),
    ),
    _Notification(
      id: '2',
      title: 'New Arrivals — Spring 2026',
      body: 'Fresh styles just dropped! Check out the latest dresses and jerseys.',
      time: '1 hour ago',
      icon: Icons.new_releases_outlined,
      iconColor: Color(0xFF6A1B9A),
      iconBg: Color(0xFFF3E5F5),
    ),
    _Notification(
      id: '3',
      title: 'Flash Sale — Up to 60% Off',
      body: 'Limited time offer on selected items. Hurry, ends at midnight!',
      time: '3 hours ago',
      icon: Icons.local_offer_outlined,
      iconColor: Color(0xFFC62828),
      iconBg: Color(0xFFFFEBEE),
    ),
    _Notification(
      id: '4',
      title: 'Order Delivered',
      body: 'Your order #HS-2038 has been delivered. Enjoy your new look!',
      time: 'Yesterday',
      icon: Icons.check_circle_outline,
      iconColor: Color(0xFF2E7D32),
      iconBg: Color(0xFFE8F5E9),
    ),
    _Notification(
      id: '5',
      title: 'Items Back in Stock',
      body: 'The Blazer Brown (Size M) you liked is back in stock. Grab it now.',
      time: 'Yesterday',
      icon: Icons.inventory_2_outlined,
      iconColor: Color(0xFFE65100),
      iconBg: Color(0xFFFFF3E0),
    ),
    _Notification(
      id: '6',
      title: 'Exclusive Member Discount',
      body: 'Use code UNIFASHION15 at checkout to save 15% on your next order.',
      time: '2 days ago',
      icon: Icons.card_giftcard_outlined,
      iconColor: Color(0xFF00695C),
      iconBg: Color(0xFFE0F2F1),
    ),
    _Notification(
      id: '7',
      title: 'Payment Confirmed',
      body: 'Payment of LKR 87.00 for order #HS-2038 was processed successfully.',
      time: '3 days ago',
      icon: Icons.receipt_long_outlined,
      iconColor: AppColors.textSecondary,
      iconBg: AppColors.grey200,
      isRead: true,
    ),
  ];

  int get _unreadCount => _notifications.where((n) => !n.isRead).length;

  void _markAllRead() {
    setState(() {
      for (final n in _notifications) {
        n.isRead = true;
      }
    });
  }

  void _markRead(String id) {
    setState(() {
      _notifications.firstWhere((n) => n.id == id).isRead = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18,
              color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Notifications', style: AppTextStyles.heading3),
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: Text(
                'Mark all read',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? _emptyState()
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
              itemCount: _notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) => _NotificationTile(
                notification: _notifications[i],
                onTap: () => _markRead(_notifications[i].id),
              ),
            ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
    );
  }

  Widget _emptyState() => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.notifications_none_outlined,
                size: 72, color: AppColors.textHint),
            const SizedBox(height: 16),
            Text('No notifications yet',
                style: AppTextStyles.heading3
                    .copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            Text("You're all caught up!",
                style: AppTextStyles.bodySmall),
          ],
        ),
      );
}

class _NotificationTile extends StatelessWidget {
  final _Notification notification;
  final VoidCallback onTap;

  const _NotificationTile({
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: notification.isRead
              ? AppColors.surface
              : AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: notification.isRead
                ? AppColors.border
                : AppColors.primary.withValues(alpha: 0.15),
            width: notification.isRead ? 0.5 : 1,
          ),
          boxShadow: notification.isRead
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon bubble
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: notification.iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(notification.icon,
                  color: notification.iconColor, size: 22),
            ),
            const SizedBox(width: 12),

            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: AppTextStyles.body.copyWith(
                            fontWeight: notification.isRead
                                ? FontWeight.w500
                                : FontWeight.w700,
                          ),
                        ),
                      ),
                      if (!notification.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.only(left: 6, top: 4),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.body,
                    style: AppTextStyles.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    notification.time,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.textHint,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
