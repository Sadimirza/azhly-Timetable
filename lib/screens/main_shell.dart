// lib/screens/main_shell.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_theme.dart';
import '../utils/auth_provider.dart';
import 'dashboard_screen.dart';
import 'search_screen.dart';
import 'free_rooms_screen.dart';
import 'timetable_heatmap_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => MainShellState();
}

class MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void goToRoomsTab() => setState(() => _selectedIndex = 2);

  final List<Widget> _screens = [
    const DashboardScreen(),
    const SearchScreen(),
    const FreeRoomsScreen(),
    const TimetableHeatmapScreen(),
    const ProfileScreen(),
  ];

  static const List<Map<String, dynamic>> _tabs = [
    {'label': 'Dashboard', 'icon': Icons.dashboard_outlined, 'active': Icons.dashboard},
    {'label': 'Search', 'icon': Icons.tune_outlined, 'active': Icons.tune},
    {'label': 'Rooms', 'icon': Icons.meeting_room_outlined, 'active': Icons.meeting_room},
    {'label': 'Heatmap', 'icon': Icons.grid_view_outlined, 'active': Icons.grid_view},
    {'label': 'Profile', 'icon': Icons.person_outline, 'active': Icons.person},
  ];

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final tabTitles = ['Dashboard', 'Search Filters', 'Free Rooms', 'Timetable Heatmap', 'Profile'];

    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: AppBar(
        backgroundColor: AppColors.navyDark,
        elevation: 0,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(color: AppColors.sidebarActive, shape: BoxShape.circle),
              child: const Center(child: Text('AZ', style: TextStyle(color: AppColors.brandPink, fontSize: 11, fontWeight: FontWeight.bold))),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('AZHLY', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 2)),
                Text(tabTitles[_selectedIndex], style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11, fontWeight: FontWeight.normal)),
              ],
            ),
          ],
        ),
        actions: [
          // Notification bell
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                onPressed: () => _showNotifications(context),
              ),
              Positioned(
                top: 10, right: 10,
                child: Container(
                  width: 16, height: 16,
                  decoration: const BoxDecoration(color: Color(0xFFEF4444), shape: BoxShape.circle),
                  child: const Center(child: Text('3', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold))),
                ),
              ),
            ],
          ),
          // User avatar
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => setState(() => _selectedIndex = 4),
              child: Container(
                width: 34, height: 34,
                decoration: BoxDecoration(
                  color: AppColors.purple,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.brandPink, width: 1.5),
                ),
                child: Center(
                  child: Text(auth.userInitial, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                ),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.navyDark,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, -3))],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_tabs.length, (i) {
                final tab = _tabs[i];
                final isActive = _selectedIndex == i;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = i),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.sidebarActive : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isActive ? tab['active'] as IconData : tab['icon'] as IconData,
                          size: 22,
                          color: isActive ? AppColors.white : AppColors.white.withOpacity(0.5),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          tab['label'] as String,
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                            color: isActive ? AppColors.white : AppColors.white.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    final notifications = [
      {'title': 'Booking Confirmed!', 'body': 'CS-101 booked for Monday 8:40 AM', 'time': '2 min ago', 'icon': Icons.check_circle, 'color': const Color(0xFF16A34A), 'read': false},
      {'title': 'Room Available', 'body': 'SE-201 is now free on Tuesday', 'time': '1 hour ago', 'icon': Icons.meeting_room, 'color': AppColors.purple, 'read': false},
      {'title': 'Booking Reminder', 'body': 'Your class starts in 30 minutes in CS-102', 'time': '3 hours ago', 'icon': Icons.alarm, 'color': const Color(0xFFEA580C), 'read': false},
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        height: MediaQuery.of(context).size.height * 0.55,
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 40, height: 4,
              decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: const [
                    Icon(Icons.notifications, color: AppColors.purple, size: 18),
                    SizedBox(width: 8),
                    Text('Notifications', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ]),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: const Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(10)),
                    child: const Text('3 new', style: TextStyle(fontSize: 11, color: Color(0xFFDC2626), fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const Divider(height: 20),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: notifications.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (ctx, i) {
                  final n = notifications[i];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(vertical: 6),
                    leading: Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(
                        color: (n['color'] as Color).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(n['icon'] as IconData, color: n['color'] as Color, size: 22),
                    ),
                    title: Text(n['title'] as String, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(n['body'] as String, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        const SizedBox(height: 2),
                        Text(n['time'] as String, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                      ],
                    ),
                    trailing: Container(
                      width: 8, height: 8,
                      decoration: const BoxDecoration(color: AppColors.purple, shape: BoxShape.circle),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(ctx),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.purple),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Mark all as read', style: TextStyle(color: AppColors.purple)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}