import 'package:flutter/material.dart';
import '../theme/colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _smsAlerts = true;
  bool _emailNotifications = false;
  bool _darkMode = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: AppColors.onyxSurface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('NOTIFICATIONS'),
            const SizedBox(height: 12),
            _buildSettingsCard([
              _buildSwitchRow(
                'Push Notifications',
                'Get notified on your device',
                _pushNotifications,
                (val) => setState(() => _pushNotifications = val),
              ),
              const Divider(color: AppColors.onyxBorder),
              _buildSwitchRow(
                'SMS Alerts',
                'Receive booking updates by SMS',
                _smsAlerts,
                (val) => setState(() => _smsAlerts = val),
              ),
              const Divider(color: AppColors.onyxBorder),
              _buildSwitchRow(
                'Email Notifications',
                'Summaries and receipts',
                _emailNotifications,
                (val) => setState(() => _emailNotifications = val),
              ),
            ]),
            const SizedBox(height: 32),
            _buildSectionHeader('APPEARANCE'),
            const SizedBox(height: 12),
            _buildSettingsCard([
              _buildSwitchRow(
                'Dark Mode',
                'Switch to dark theme',
                _darkMode,
                (val) => setState(() => _darkMode = val),
              ),
            ]),
            const SizedBox(height: 32),
            _buildSectionHeader('ACCOUNT'),
            const SizedBox(height: 12),
            _buildSettingsCard([
              _buildNavigationRow('Change Password', 'Update your security', () {}),
              const Divider(color: AppColors.onyxBorder),
              _buildNavigationRow('Language', 'English', () {}),
            ]),
            const SizedBox(height: 32),
            _buildSectionHeader('SUPPORT'),
            const SizedBox(height: 12),
            _buildSettingsCard([
              _buildNavigationRow('Help & Support', 'Get assistance', () {}),
              const Divider(color: AppColors.onyxBorder),
              _buildNavigationRow('Privacy Policy', 'View legal guidelines', () {}),
              const Divider(color: AppColors.onyxBorder),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('App Version', style: TextStyle(color: AppColors.textPrimary)),
                    Text('v1.0.0', style: TextStyle(color: AppColors.textMuted)),
                  ],
                ),
              ),
            ]),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Delete Account', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.textMuted,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.onyxSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.onyxBorder),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSwitchRow(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
                Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            activeColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationRow(String title, String subtitle, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
                Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
            const Icon(Icons.chevron_right, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}
