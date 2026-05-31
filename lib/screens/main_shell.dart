// lib/screens/main_shell.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_theme.dart';
import '../utils/auth_provider.dart';
import 'dashboard_screen.dart';
import 'find_room_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'login_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, dynamic>> _menuItems = [
    {'title': 'Dashboard', 'icon': Icons.dashboard_outlined, 'activeIcon': Icons.dashboard},
    {'title': 'Find Room', 'icon': Icons.search_outlined, 'activeIcon': Icons.search},
    {'title': 'Notifications', 'icon': Icons.notifications_outlined, 'activeIcon': Icons.notifications},
    {'title': 'Profile', 'icon': Icons.person_outline, 'activeIcon': Icons.person},
    {'title': 'Settings', 'icon': Icons.settings_outlined, 'activeIcon': Icons.settings},
  ];

  Widget _getScreen(int index) {
    switch (index) {
      case 0: return const DashboardScreen();
      case 1: return const FindRoomScreen();
      case 2: return const NotificationsScreen();
      case 3: return const ProfileScreen();
      case 4: return const SettingsScreen();
      default: return const DashboardScreen();
    }
  }

  void _showLogoutDialog(BuildContext context, AuthProvider auth) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to logout from AZHLY?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await auth.logout();
              if (context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFDC2626)),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.bgLight,

      // ─── App Bar ───
      appBar: AppBar(
        backgroundColor: AppColors.navyDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: Row(
          children: [
            // AZHLY Logo placeholder - replace with real logo image later
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                color: AppColors.sidebarActive,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text('AZ', style: TextStyle(color: AppColors.brandPink, fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 8),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('AZHLY', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 2)),
                Text('Smart Timetable System', style: TextStyle(color: Color(0x88FFFFFF), fontSize: 9, fontWeight: FontWeight.normal)),
              ],
            ),
          ],
        ),
        actions: [
          // Search icon
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              setState(() => _currentIndex = 1);
              _scaffoldKey.currentState?.closeDrawer();
            },
          ),
          // Notification bell with badge
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                onPressed: () {
                  setState(() => _currentIndex = 2);
                },
              ),
              Positioned(
                top: 10, right: 10,
                child: Container(
                  width: 16, height: 16,
                  decoration: const BoxDecoration(color: AppColors.brandPink, shape: BoxShape.circle),
                  child: const Center(child: Text('3', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold))),
                ),
              ),
            ],
          ),
          // User avatar
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => setState(() => _currentIndex = 3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        auth.userName.isNotEmpty ? auth.userName : 'User',
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        auth.userDept.replaceAll(RegExp(r'\s*\([^)]*\)'), '').trim(),
                        style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 10),
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  Container(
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
                ],
              ),
            ),
          ),
        ],
      ),

      // ─── Drawer ───
      drawer: Drawer(
        backgroundColor: AppColors.navyDark,
        child: SafeArea(
          child: Column(
            children: [
              // Drawer Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 56, height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.purple,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.brandPink, width: 2),
                      ),
                      child: Center(
                        child: Text(auth.userInitial, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(auth.userName.isNotEmpty ? auth.userName : 'User', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    Text(auth.userEmail, style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 12)),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(color: AppColors.sidebarActive, borderRadius: BorderRadius.circular(20)),
                      child: Text(
                        auth.userDept.replaceAll(RegExp(r'\s*\([^)]*\)'), '').trim(),
                        style: const TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: Color(0x33FFFFFF), height: 1),
              const SizedBox(height: 8),

              // Menu Items
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    ..._menuItems.asMap().entries.map((entry) {
                      final i = entry.key;
                      final item = entry.value;
                      final isActive = _currentIndex == i;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        decoration: BoxDecoration(
                          color: isActive ? AppColors.sidebarActive : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          dense: true,
                          leading: Icon(
                            isActive ? item['activeIcon'] as IconData : item['icon'] as IconData,
                            color: isActive ? Colors.white : Colors.white.withOpacity(0.6),
                            size: 22,
                          ),
                          title: Text(
                            item['title'] as String,
                            style: TextStyle(
                              color: isActive ? Colors.white : Colors.white.withOpacity(0.7),
                              fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                              fontSize: 14,
                            ),
                          ),
                          // Notification badge
                          trailing: i == 2
                              ? Container(
                                  width: 20, height: 20,
                                  decoration: const BoxDecoration(color: AppColors.brandPink, shape: BoxShape.circle),
                                  child: const Center(child: Text('3', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                                )
                              : null,
                          onTap: () {
                            setState(() => _currentIndex = i);
                            Navigator.pop(context);
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),

              // Logout button at bottom
              const Divider(color: Color(0x33FFFFFF), height: 1),
              Padding(
                padding: const EdgeInsets.all(12),
                child: ListTile(
                  dense: true,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  tileColor: const Color(0x22FF0000),
                  leading: const Icon(Icons.logout, color: Color(0xFFFF6B6B), size: 22),
                  title: const Text('Logout', style: TextStyle(color: Color(0xFFFF6B6B), fontWeight: FontWeight.w600, fontSize: 14)),
                  onTap: () {
                    Navigator.pop(context);
                    _showLogoutDialog(context, auth);
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // ─── Body ───
      body: _getScreen(_currentIndex),
    );
  }
}