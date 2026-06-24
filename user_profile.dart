import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../screens/login_screen.dart';
import '../screens/workers_home_shell_screen.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});

  void _switchToWorkerMode(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const WorkerHomeShell()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Account', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -0.5)),
        backgroundColor: AppColors.background,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: AppColors.textSecondary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 2),
                  ),
                  child: const CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.onyxSurface,
                    child: Icon(Icons.person, size: 50, color: AppColors.textSecondary),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                  child: const Icon(Icons.camera_alt, size: 16, color: AppColors.onyx),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Kgosi Modise',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: AppColors.textPrimary,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'kgosi.modise@tiro.bw',
              style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 40),
            _buildSectionHeader('GENERAL'),
            _ProfileTile(
              icon: Icons.person_outline,
              label: 'Personal Information',
              onTap: () {},
            ),
            _ProfileTile(
              icon: Icons.history,
              label: 'Booking History',
              onTap: () {},
            ),
            _ProfileTile(
              icon: Icons.payment,
              label: 'Payment Methods',
              onTap: () {},
            ),
            const SizedBox(height: 24),
            _buildSectionHeader('MODE'),
            _ProfileTile(
              icon: Icons.sync,
              label: 'Switch to Worker Mode',
              color: AppColors.primary,
              onTap: () => _switchToWorkerMode(context),
            ),
            const SizedBox(height: 24),
            _buildSectionHeader('DANGER ZONE'),
            _ProfileTile(
              icon: Icons.logout,
              label: 'Sign Out',
              color: AppColors.error,
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 12),
        child: Text(
          title,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const _ProfileTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.onyxSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.onyxBorder),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        leading: Icon(icon, color: color ?? AppColors.primary, size: 22),
        title: Text(
          label,
          style: TextStyle(
            color: color ?? AppColors.textPrimary,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 20),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
