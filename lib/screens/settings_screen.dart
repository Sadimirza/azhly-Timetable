// lib/screens/settings_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _emailAlerts = true;
  bool _darkMode = false;
  bool _soundOn = true;
  String _language = 'English';
  String _theme = 'System Default';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Settings',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 4),
          const Text('Manage your app preferences',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          _buildSection('Notifications', [
            _buildToggle(
                Icons.notifications_outlined,
                'Push Notifications',
                'Receive booking updates',
                _notifications,
                (v) => setState(() => _notifications = v)),
            _buildToggle(
                Icons.email_outlined,
                'Email Alerts',
                'Get alerts via email',
                _emailAlerts,
                (v) => setState(() => _emailAlerts = v)),
            _buildToggle(
                Icons.volume_up_outlined,
                'Sound',
                'Notification sounds',
                _soundOn,
                (v) => setState(() => _soundOn = v)),
          ]),
          const SizedBox(height: 14),
          _buildSection('Appearance', [
            _buildToggle(
                Icons.dark_mode_outlined,
                'Dark Mode',
                'Switch to dark theme',
                _darkMode,
                (v) => setState(() => _darkMode = v)),
            _buildTile(
                Icons.language_outlined,
                'Language',
                _language,
                () => _showPicker(
                    context,
                    'Language',
                    ['English', 'Urdu', 'Arabic', 'French'],
                    (v) => setState(() => _language = v))),
            _buildTile(
                Icons.palette_outlined,
                'Theme',
                _theme,
                () => _showPicker(
                    context,
                    'Theme',
                    ['System Default', 'Light', 'Dark'],
                    (v) => setState(() => _theme = v))),
          ]),
          const SizedBox(height: 14),
          _buildSection('Account & Privacy', [
            _buildTile(Icons.lock_outline, 'Privacy Policy', '', () {}),
            _buildTile(
                Icons.description_outlined, 'Terms of Service', '', () {}),
            _buildTile(Icons.security_outlined, 'Security Settings', '', () {}),
            _buildTile(Icons.delete_outline, 'Delete Account', '', () {},
                isDestructive: true),
          ]),
          const SizedBox(height: 14),
          _buildSection('About', [
            _buildTile(Icons.info_outline, 'App Version', '1.0.0', () {}),
            _buildTile(Icons.help_outline, 'Help & Support', '', () {}),
            _buildTile(Icons.star_border, 'Rate App', '', () {}),
          ]),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 2),
          child: Text(title,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                  letterSpacing: 0.5)),
        ),
        Container(
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.card),
              boxShadow: AppShadow.card),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildToggle(IconData icon, String title, String sub, bool value,
      ValueChanged<bool> onChanged) {
    return ListTile(
      dense: true,
      leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(9)),
          child: Icon(icon, color: AppColors.purple, size: 18)),
      title: Text(title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      subtitle: Text(sub,
          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
      trailing: Switch(
          value: value, activeColor: AppColors.purple, onChanged: onChanged),
    );
  }

  Widget _buildTile(IconData icon, String title, String sub, VoidCallback onTap,
      {bool isDestructive = false}) {
    return ListTile(
      dense: true,
      onTap: onTap,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
            color: isDestructive
                ? const Color(0xFFFEE2E2)
                : const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(9)),
        child: Icon(icon,
            color: isDestructive ? const Color(0xFFDC2626) : AppColors.purple,
            size: 18),
      ),
      title: Text(title,
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isDestructive
                  ? const Color(0xFFDC2626)
                  : AppColors.textPrimary)),
      subtitle: sub.isNotEmpty
          ? Text(sub,
              style:
                  const TextStyle(fontSize: 11, color: AppColors.textSecondary))
          : null,
      trailing: Icon(Icons.arrow_forward_ios,
          size: 14,
          color: isDestructive
              ? const Color(0xFFDC2626)
              : AppColors.textSecondary),
    );
  }

  void _showPicker(BuildContext context, String title, List<String> options,
      ValueChanged<String> onSelect) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: options
              .map((o) => ListTile(
                    title: Text(o),
                    onTap: () {
                      onSelect(o);
                      Navigator.pop(ctx);
                    },
                  ))
              .toList(),
        ),
      ),
    );
  }
}
