// lib/screens/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_theme.dart';
import '../utils/auth_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  String _todayDate() {
    final now = DateTime.now();
    final days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}, ${days[now.weekday - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome + Date Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary),
                        children: [
                          TextSpan(
                              text:
                                  'Welcome back, ${auth.userName.isNotEmpty ? auth.userName : "User"}! '),
                          const TextSpan(text: '👋'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                        "Here's what's happening with your schedule today.",
                        style: TextStyle(
                            fontSize: 12, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: AppShadow.card),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.calendar_today,
                        size: 12, color: AppColors.purple),
                    const SizedBox(width: 5),
                    Text(_todayDate(),
                        style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Stats Cards
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _statCard('12', 'My Classes', 'Today', Icons.class_outlined,
                    AppColors.purple, const Color(0xFFEDE9FE)),
                const SizedBox(width: 10),
                _statCard(
                    '${auth.totalBookings}',
                    'Bookings',
                    'This Month',
                    Icons.calendar_month_outlined,
                    AppColors.brandPink,
                    const Color(0xFFFCE7F3)),
                const SizedBox(width: 10),
                _statCard(
                    '3',
                    'Pending Requests',
                    'Approval',
                    Icons.pending_outlined,
                    const Color(0xFFF59E0B),
                    const Color(0xFFFEF3C7)),
                const SizedBox(width: 10),
                _statCard(
                    '${auth.thisWeekBookings}',
                    'Favourite Rooms',
                    'Saved',
                    Icons.star_outline,
                    const Color(0xFF10B981),
                    const Color(0xFFD1FAE5)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // My Booking Requests
          _buildBookingRequests(),
          const SizedBox(height: 16),

          // Recent Notifications preview
          _buildNotificationsPreview(context),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _statCard(String value, String label, String sub, IconData icon,
      Color color, Color bgColor) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.card),
          boxShadow: AppShadow.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
                color: bgColor, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 10),
          Text(value,
              style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold, color: color)),
          Text(label,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary)),
          Text(sub,
              style: const TextStyle(
                  fontSize: 11, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          // Wave
          CustomPaint(
              size: const Size(double.infinity, 18),
              painter: _WavePainter(color)),
        ],
      ),
    );
  }

  Widget _buildBookingRequests() {
    final requests = [
      {
        'room': 'B-213',
        'slot': '1:30 PM - 3:00 PM',
        'date': '23 May 2025',
        'status': 'Pending'
      },
      {
        'room': 'B-206',
        'slot': '1:30 PM - 3:00 PM',
        'date': '21 May 2025',
        'status': 'Approved'
      },
      {
        'room': 'B-101',
        'slot': '1:30 PM - 3:00 PM',
        'date': '20 May 2025',
        'status': 'Rejected'
      },
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.card),
          boxShadow: AppShadow.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('My Booking Requests',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary)),
              Text('View All',
                  style: TextStyle(
                      fontSize: 12,
                      color: AppColors.purple,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 10),
          ...requests.map((r) {
            Color statusColor;
            Color statusBg;
            switch (r['status']) {
              case 'Approved':
                statusColor = const Color(0xFF15803D);
                statusBg = const Color(0xFFDCFCE7);
                break;
              case 'Rejected':
                statusColor = const Color(0xFFDC2626);
                statusBg = const Color(0xFFFEE2E2);
                break;
              default:
                statusColor = const Color(0xFFB45309);
                statusBg = const Color(0xFFFEF3C7);
            }
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                  color: AppColors.bgLight,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.border)),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                        color: const Color(0xFFEDE9FE),
                        borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.meeting_room_outlined,
                        color: AppColors.purple, size: 18),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Room ${r['room']}',
                            style: const TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w600)),
                        Text('${r['slot']} • ${r['date']}',
                            style: const TextStyle(
                                fontSize: 11, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                        color: statusBg,
                        borderRadius: BorderRadius.circular(8)),
                    child: Text(r['status']!,
                        style: TextStyle(
                            fontSize: 10,
                            color: statusColor,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildNotificationsPreview(BuildContext context) {
    final notifs = [
      {
        'text': 'Your request for room B-205 has been approved.',
        'time': '2 min ago',
        'type': 'success'
      },
      {
        'text': 'Your request for room B-101 has been rejected.',
        'time': '1 day ago',
        'type': 'error'
      },
      {
        'text': 'New class scheduled in B-213 tomorrow.',
        'time': '2 days ago',
        'type': 'info'
      },
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.card),
          boxShadow: AppShadow.card),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Recent Notifications',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary)),
              Text('View All',
                  style: TextStyle(
                      fontSize: 12,
                      color: AppColors.purple,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 10),
          ...notifs.map((n) {
            final color = n['type'] == 'success'
                ? const Color(0xFF15803D)
                : n['type'] == 'error'
                    ? const Color(0xFFDC2626)
                    : AppColors.purple;
            final bg = n['type'] == 'success'
                ? const Color(0xFFDCFCE7)
                : n['type'] == 'error'
                    ? const Color(0xFFFEE2E2)
                    : const Color(0xFFEDE9FE);
            final icon = n['type'] == 'success'
                ? Icons.check_circle_outline
                : n['type'] == 'error'
                    ? Icons.cancel_outlined
                    : Icons.info_outline;
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                        color: bg, borderRadius: BorderRadius.circular(8)),
                    child: Icon(icon, color: color, size: 16),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(n['text']!,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.textPrimary))),
                  const SizedBox(width: 6),
                  Text(n['time']!,
                      style: const TextStyle(
                          fontSize: 10, color: AppColors.textSecondary)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  final Color color;
  _WavePainter(this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.35)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final path = Path();
    path.moveTo(0, size.height * 0.5);
    for (double x = 0; x <= size.width; x++) {
      path.lineTo(
          x,
          size.height * 0.5 +
              4 * (x % 20 < 10 ? (x % 10) / 10 - 0.5 : 0.5 - (x % 10) / 10));
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}
