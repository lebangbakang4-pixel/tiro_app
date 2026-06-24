import 'package:flutter/material.dart';
import '../theme/colors.dart';

enum NotificationAudience {
  client,
  worker,
}

class NotificationsScreen extends StatefulWidget {
  final bool embedded;
  final NotificationAudience audience;

  const NotificationsScreen({
    super.key,
    this.embedded = false,
    this.audience = NotificationAudience.worker,
  });

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<Map<String, dynamic>> notifications = [
    {
      'title': 'New Quote Received',
      'message': 'John Plumbing submitted a quote for your job.',
      'icon': Icons.payments_outlined,
      'color': AppColors.success,
      'time': '2m ago',
      'isRead': false,
    },
    {
      'title': 'Booking Confirmed',
      'message': 'Your booking with Sarah Cleaning is confirmed.',
      'icon': Icons.calendar_today_outlined,
      'color': AppColors.primary,
      'time': '1h ago',
      'isRead': true,
    },
    {
      'title': 'New Message',
      'message': 'You have a new message from Mike Electrician.',
      'icon': Icons.chat_bubble_outline,
      'color': AppColors.warning,
      'time': '3h ago',
      'isRead': true,
    },
    {
      'title': 'Job Completed',
      'message': 'Please rate your recent service.',
      'icon': Icons.check_circle_outline,
      'color': AppColors.accent,
      'time': 'Yesterday',
      'isRead': true,
    },
  ];

  void _markAllRead() {
    setState(() {
      for (final n in notifications) {
        n['isRead'] = true;
      }
    });
  }

  void _clearAll() {
    setState(() => notifications.clear());
  }

  void _markOneRead(Map<String, dynamic> notification) {
    setState(() => notification['isRead'] = true);
  }

  PopupMenuButton<String> _menuButton() {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert, color: AppColors.textSecondary),
      onSelected: (value) {
        if (value == 'mark_all') _markAllRead();
        if (value == 'clear_all') _clearAll();
      },
      itemBuilder: (context) => const [
        PopupMenuItem(value: 'mark_all', child: Text('Mark all as read')),
        PopupMenuItem(value: 'clear_all', child: Text('Clear all')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: widget.embedded
          ? AppBar(
              backgroundColor: AppColors.background,
              elevation: 0,
              automaticallyImplyLeading: false,
              title: const Text('Notifications', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -0.5)),
              actions: notifications.isEmpty ? null : [_menuButton(), const SizedBox(width: 8)],
            )
          : AppBar(
              title: const Text('Notifications', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -0.5)),
              backgroundColor: AppColors.background,
              actions: notifications.isEmpty ? null : [_menuButton(), const SizedBox(width: 8)],
            ),
      body: notifications.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off_outlined, size: 64, color: AppColors.textMuted),
                  SizedBox(height: 16),
                  Text(
                    'No notifications yet',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                final bool isRead = notification['isRead'] as bool;
                final color = notification['color'] as Color;

                return InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => _markOneRead(notification),
                  child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: !isRead ? AppColors.primary.withOpacity(0.03) : AppColors.onyxSurface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: !isRead ? AppColors.primary.withOpacity(0.2) : AppColors.onyxBorder),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          notification['icon'] as IconData,
                          color: color,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  notification['title'] as String,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textPrimary,
                                    fontSize: 15,
                                  ),
                                ),
                                if (!isRead)
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              notification['message'] as String,
                              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.4),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              notification['time'] as String,
                              style: const TextStyle(fontSize: 11, color: AppColors.textMuted, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  ),
                );
              },
            ),
    );
  }
}