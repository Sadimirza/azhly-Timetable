// lib/screens/notifications_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {'title': 'Booking Approved!', 'body': 'Your request for room B-205 has been approved.', 'time': '2 min ago', 'type': 'success', 'read': false},
    {'title': 'Booking Rejected', 'body': 'Your request for room B-101 has been rejected.', 'time': '1 day ago', 'type': 'error', 'read': false},
    {'title': 'New Class Scheduled', 'body': 'New class scheduled in B-213 tomorrow at 10 AM.', 'time': '2 days ago', 'type': 'info', 'read': false},
    {'title': 'Room Available', 'body': 'Room A-101 is now available for your time slot.', 'time': '3 days ago', 'type': 'success', 'read': true},
    {'title': 'Reminder', 'body': 'Your booking for C-301 starts in 30 minutes.', 'time': '4 days ago', 'type': 'warning', 'read': true},
  ];

  Color _typeColor(String type) {
    switch (type) {
      case 'success': return const Color(0xFF15803D);
      case 'error': return const Color(0xFFDC2626);
      case 'warning': return const Color(0xFFB45309);
      default: return AppColors.purple;
    }
  }

  Color _typeBg(String type) {
    switch (type) {
      case 'success': return const Color(0xFFDCFCE7);
      case 'error': return const Color(0xFFFEE2E2);
      case 'warning': return const Color(0xFFFEF3C7);
      default: return const Color(0xFFEDE9FE);
    }
  }

  IconData _typeIcon(String type) {
    switch (type) {
      case 'success': return Icons.check_circle_outline;
      case 'error': return Icons.cancel_outlined;
      case 'warning': return Icons.warning_amber_outlined;
      default: return Icons.info_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final unread = _notifications.where((n) => n['read'] == false).length;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Notifications', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('$unread unread notifications', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
              if (unread > 0)
                TextButton(
                  onPressed: () => setState(() { for (var n in _notifications) n['read'] = true; }),
                  child: const Text('Mark all read', style: TextStyle(color: AppColors.purple, fontSize: 12)),
                ),
            ],
          ),
          const SizedBox(height: 16),
          ..._notifications.asMap().entries.map((entry) {
            final n = entry.value;
            final isUnread = n['read'] == false;
            return GestureDetector(
              onTap: () => setState(() => n['read'] = true),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isUnread ? const Color(0xFFFAF5FF) : Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  boxShadow: AppShadow.card,
                  border: Border.all(color: isUnread ? const Color(0xFFE9D5FF) : AppColors.border),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(color: _typeBg(n['type']), shape: BoxShape.circle),
                      child: Icon(_typeIcon(n['type']), color: _typeColor(n['type']), size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(n['title'], style: TextStyle(fontSize: 14, fontWeight: isUnread ? FontWeight.bold : FontWeight.w600, color: AppColors.textPrimary)),
                          const SizedBox(height: 3),
                          Text(n['body'], style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.4)),
                          const SizedBox(height: 4),
                          Text(n['time'], style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    if (isUnread)
                      Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.purple, shape: BoxShape.circle)),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}