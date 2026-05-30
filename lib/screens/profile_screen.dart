// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_theme.dart';
import '../constants/app_data.dart';
import '../utils/auth_provider.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsOn = true;
  bool _darkMode = false;
  String _selectedLanguage = 'English';

  // Edit Profile Dialog
  void _showEditProfileDialog(BuildContext context, AuthProvider auth) {
    final nameCtrl = TextEditingController(text: auth.userName);
    final emailCtrl = TextEditingController(text: auth.userEmail);
    String selectedDept = auth.userDept;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.person_outline, color: AppColors.purple, size: 20),
              SizedBox(width: 8),
              Text('Edit Profile',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Full Name',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 5),
                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(
                    hintText: 'Your name',
                    filled: true,
                    fillColor: AppColors.bgLight,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.border)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.border)),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Email',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 5),
                TextField(
                  controller: emailCtrl,
                  decoration: InputDecoration(
                    hintText: 'your@email.com',
                    filled: true,
                    fillColor: AppColors.bgLight,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.border)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.border)),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Department',
                    style: TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 5),
                DropdownButtonFormField<String>(
                  value: selectedDept,
                  isDense: true,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.bgLight,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.border)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: AppColors.border)),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                  ),
                  items: kDepartments
                      .where((d) => d != 'All Departments')
                      .map((d) => DropdownMenuItem(
                          value: d,
                          child: Text(d, style: const TextStyle(fontSize: 12))))
                      .toList(),
                  onChanged: (v) => setDlgState(() => selectedDept = v!),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () async {
                await auth.updateProfile(
                  name: nameCtrl.text.trim(),
                  email: emailCtrl.text.trim(),
                  department: selectedDept,
                );
                if (ctx.mounted) Navigator.pop(ctx);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Profile updated successfully!'),
                      backgroundColor: const Color(0xFF16A34A),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  );
                }
              },
              style:
                  ElevatedButton.styleFrom(backgroundColor: AppColors.purple),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  // Change Password Dialog
  void _showChangePasswordDialog(BuildContext context, AuthProvider auth) {
    final oldPassCtrl = TextEditingController();
    final newPassCtrl = TextEditingController();
    final confirmPassCtrl = TextEditingController();
    bool obscure1 = true, obscure2 = true, obscure3 = true;
    String? error;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.lock_outline, color: AppColors.purple, size: 20),
              SizedBox(width: 8),
              Text('Change Password',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (error != null)
                  Container(
                    padding: const EdgeInsets.all(8),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                        color: const Color(0xFFFEE2E2),
                        borderRadius: BorderRadius.circular(8)),
                    child: Text(error!,
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFFDC2626))),
                  ),
                _passField('Current Password', oldPassCtrl, obscure1,
                    () => setDlgState(() => obscure1 = !obscure1)),
                const SizedBox(height: 10),
                _passField('New Password', newPassCtrl, obscure2,
                    () => setDlgState(() => obscure2 = !obscure2)),
                const SizedBox(height: 10),
                _passField('Confirm New Password', confirmPassCtrl, obscure3,
                    () => setDlgState(() => obscure3 = !obscure3)),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () async {
                if (newPassCtrl.text != confirmPassCtrl.text) {
                  setDlgState(() => error = 'New passwords do not match!');
                  return;
                }
                if (newPassCtrl.text.length < 6) {
                  setDlgState(
                      () => error = 'Password must be at least 6 characters!');
                  return;
                }
                final success = await auth.changePassword(
                  oldPassword: oldPassCtrl.text,
                  newPassword: newPassCtrl.text,
                );
                if (success) {
                  if (ctx.mounted) Navigator.pop(ctx);
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Password changed successfully!'),
                        backgroundColor: const Color(0xFF16A34A),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                  }
                } else {
                  setDlgState(() => error = 'Current password is incorrect!');
                }
              },
              style:
                  ElevatedButton.styleFrom(backgroundColor: AppColors.purple),
              child: const Text('Update'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _passField(String label, TextEditingController ctrl, bool obscure,
      VoidCallback toggle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style:
                const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        const SizedBox(height: 5),
        TextField(
          controller: ctrl,
          obscureText: obscure,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.bgLight,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.border)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.border)),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            isDense: true,
            suffixIcon: IconButton(
              icon: Icon(
                  obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 18),
              onPressed: toggle,
            ),
          ),
        ),
      ],
    );
  }

  // Language Dialog
  void _showLanguageDialog(BuildContext context) {
    final languages = ['English', 'Urdu', 'Arabic', 'French'];
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Select Language',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: languages
              .map((lang) => RadioListTile<String>(
                    value: lang,
                    groupValue: _selectedLanguage,
                    title: Text(lang),
                    activeColor: AppColors.purple,
                    onChanged: (v) {
                      setState(() => _selectedLanguage = v!);
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Language changed to $v'),
                          backgroundColor: AppColors.purple,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      );
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }

  // Help & FAQ Dialog
  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.help_outline, color: AppColors.purple, size: 20),
            SizedBox(width: 8),
            Text('Help & FAQ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _faqItem('How to book a room?',
                  'Go to Free Rooms tab, select a room and tap Book Room button.'),
              _faqItem('How to find free rooms?',
                  'Use Search Filters tab to filter by day, time, and department.'),
              _faqItem('What is AI Suggestions?',
                  'AI Suggestions tab recommends the best room based on your filters.'),
              _faqItem('How to view timetable?',
                  'Go to Heatmap tab to see room availability across all time slots.'),
              _faqItem('How to logout?',
                  'Go to Profile tab and tap the Logout button at the bottom.'),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.purple),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  Widget _faqItem(String q, String a) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(q,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.purple)),
          const SizedBox(height: 3),
          Text(a,
              style: const TextStyle(
                  fontSize: 12, color: AppColors.textSecondary, height: 1.4)),
        ],
      ),
    );
  }

  // About Dialog
  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                  color: AppColors.purple, shape: BoxShape.circle),
              child: const Center(
                  child: Text('AZ',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold))),
            ),
            const SizedBox(height: 14),
            const Text('AZHLY',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3)),
            const Text('Smart Room Finder',
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 10),
            const Text('Version 1.0.0',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            const Text(
                'Developed for university room management. Find, book, and manage classroom bookings efficiently.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 12, color: AppColors.textSecondary, height: 1.5)),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.purple),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  // Rate App Dialog
  void _showRateDialog(BuildContext context) {
    int selectedStars = 5;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Rate AZHLY',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('How would you rate your experience?',
                  style:
                      TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                    5,
                    (i) => GestureDetector(
                          onTap: () => setDlgState(() => selectedStars = i + 1),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Icon(
                              i < selectedStars
                                  ? Icons.star
                                  : Icons.star_border,
                              color: const Color(0xFFF59E0B),
                              size: 36,
                            ),
                          ),
                        )),
              ),
              const SizedBox(height: 8),
              Text('$selectedStars / 5 stars',
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.textSecondary)),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content:
                        Text('Thank you for rating $selectedStars stars! ⭐'),
                    backgroundColor: const Color(0xFF16A34A),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                );
              },
              style:
                  ElevatedButton.styleFrom(backgroundColor: AppColors.purple),
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthProvider auth) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title:
            const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to logout from AZHLY?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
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
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDC2626)),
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
      backgroundColor: AppColors.bgLight,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Navy header
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                  24, MediaQuery.of(context).padding.top + 20, 24, 30),
              decoration: const BoxDecoration(
                color: AppColors.navyDark,
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(28)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.purple,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.brandPink, width: 3),
                      boxShadow: [
                        BoxShadow(
                            color: AppColors.purple.withOpacity(0.4),
                            blurRadius: 16,
                            spreadRadius: 2)
                      ],
                    ),
                    child: Center(
                        child: Text(auth.userInitial,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.bold))),
                  ),
                  const SizedBox(height: 14),
                  Text(auth.userName.isNotEmpty ? auth.userName : 'User',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(auth.userEmail,
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.6), fontSize: 13)),
                  const SizedBox(height: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                    decoration: BoxDecoration(
                        color: AppColors.sidebarActive,
                        borderRadius: BorderRadius.circular(AppRadius.chip)),
                    child: Text(auth.userDept,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
            ),

            // Stats
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  _buildStatTile(
                      'Bookings', '12', Icons.calendar_month_outlined),
                  const SizedBox(width: 10),
                  _buildStatTile(
                      'Rooms Used', '7', Icons.meeting_room_outlined),
                  const SizedBox(width: 10),
                  _buildStatTile('This Week', '3', Icons.today_outlined),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  // Account Section
                  _buildSection('Account', [
                    _buildMenuItem(Icons.person_outline, 'Edit Profile',
                        subtitle: 'Update your information',
                        onTap: () => _showEditProfileDialog(context, auth)),
                    _buildMenuItem(Icons.lock_outline, 'Change Password',
                        subtitle: 'Update security settings',
                        onTap: () => _showChangePasswordDialog(context, auth)),
                    _buildMenuItem(Icons.school_outlined, 'Department',
                        subtitle: auth.userDept,
                        onTap: () => _showEditProfileDialog(context, auth)),
                  ]),
                  const SizedBox(height: 12),

                  // Preferences Section
                  _buildSection('Preferences', [
                    _buildMenuItemWithTrailing(
                      Icons.notifications_outlined,
                      'Notifications',
                      subtitle: _notificationsOn ? 'Enabled' : 'Disabled',
                      trailing: Switch(
                        value: _notificationsOn,
                        activeColor: AppColors.purple,
                        onChanged: (v) {
                          setState(() => _notificationsOn = v);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text(v
                                ? 'Notifications enabled!'
                                : 'Notifications disabled!'),
                            backgroundColor: AppColors.purple,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ));
                        },
                      ),
                    ),
                    _buildMenuItemWithTrailing(
                      Icons.dark_mode_outlined,
                      'Dark Mode',
                      subtitle: _darkMode ? 'Enabled' : 'Disabled',
                      trailing: Switch(
                        value: _darkMode,
                        activeColor: AppColors.purple,
                        onChanged: (v) {
                          setState(() => _darkMode = v);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text(v
                                ? 'Dark mode enabled!'
                                : 'Dark mode disabled!'),
                            backgroundColor: AppColors.purple,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ));
                        },
                      ),
                    ),
                    _buildMenuItem(Icons.language_outlined, 'Language',
                        subtitle: _selectedLanguage,
                        onTap: () => _showLanguageDialog(context)),
                  ]),
                  const SizedBox(height: 12),

                  // Support Section
                  _buildSection('Support', [
                    _buildMenuItem(Icons.help_outline, 'Help & FAQ',
                        subtitle: 'Get assistance',
                        onTap: () => _showHelpDialog(context)),
                    _buildMenuItem(Icons.info_outline, 'About AZHLY',
                        subtitle: 'Version 1.0.0',
                        onTap: () => _showAboutDialog(context)),
                    _buildMenuItem(Icons.star_border, 'Rate App',
                        subtitle: 'Share your feedback',
                        onTap: () => _showRateDialog(context)),
                  ]),
                  const SizedBox(height: 12),

                  // Logout
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      boxShadow: AppShadow.card,
                    ),
                    child: ListTile(
                      onTap: () => _showLogoutDialog(context, auth),
                      leading: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                            color: const Color(0xFFFEE2E2),
                            borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.logout,
                            color: Color(0xFFDC2626), size: 20),
                      ),
                      title: const Text('Logout',
                          style: TextStyle(
                              color: Color(0xFFDC2626),
                              fontWeight: FontWeight.w600,
                              fontSize: 14)),
                      subtitle: const Text('Sign out from your account',
                          style: TextStyle(fontSize: 12)),
                      trailing: const Icon(Icons.arrow_forward_ios,
                          size: 14, color: Color(0xFFDC2626)),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatTile(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppRadius.card),
            boxShadow: AppShadow.card),
        child: Column(
          children: [
            Icon(icon, color: AppColors.purple, size: 22),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary)),
            Text(label,
                style: AppTextStyles.bodySmall, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6, left: 2),
          child: Text(title, style: AppTextStyles.labelSmall),
        ),
        Container(
          decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppRadius.card),
              boxShadow: AppShadow.card),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title,
      {String? subtitle, VoidCallback? onTap}) {
    return ListTile(
      dense: true,
      onTap: onTap,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(9)),
        child: Icon(icon, color: AppColors.purple, size: 18),
      ),
      title: Text(title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      subtitle: subtitle != null
          ? Text(subtitle, style: AppTextStyles.bodySmall)
          : null,
      trailing: const Icon(Icons.arrow_forward_ios,
          size: 14, color: AppColors.textSecondary),
    );
  }

  Widget _buildMenuItemWithTrailing(IconData icon, String title,
      {String? subtitle, required Widget trailing}) {
    return ListTile(
      dense: true,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(9)),
        child: Icon(icon, color: AppColors.purple, size: 18),
      ),
      title: Text(title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      subtitle: subtitle != null
          ? Text(subtitle, style: AppTextStyles.bodySmall)
          : null,
      trailing: trailing,
    );
  }
}
