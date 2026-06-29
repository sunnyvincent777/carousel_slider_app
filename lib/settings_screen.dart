import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSettingsTile(CupertinoIcons.person, 'Account Settings'),
          _buildSettingsTile(CupertinoIcons.bell, 'Notifications'),
          _buildSettingsTile(CupertinoIcons.eye, 'Privacy & Security'),
          _buildSettingsTile(
            CupertinoIcons.color_filter,
            'Theme Customization',
          ),
          _buildSettingsTile(CupertinoIcons.question_circle, 'Help & Support'),
          const SizedBox(height: 32),
          ListTile(
            leading: const Icon(
              CupertinoIcons.square_arrow_left,
              color: Colors.redAccent,
            ),
            title: const Text(
              'Log Out',
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              // Logout karke wapas Login Screen par bhej dein
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(title, style: const TextStyle(fontSize: 16)),
        trailing: const Icon(
          CupertinoIcons.chevron_right,
          color: Colors.grey,
          size: 18,
        ),
        tileColor: const Color(0xFF111111),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: () {},
      ),
    );
  }
}
