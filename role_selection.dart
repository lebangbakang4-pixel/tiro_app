import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../screens/workers_home_shell_screen.dart';
import '../screens/home_dashboard.dart';

enum UserRole { worker, client }

class ChooseRoleScreen extends StatelessWidget {
  const ChooseRoleScreen({super.key});

  void _selectRole(BuildContext context, UserRole role) {
    // Navigate to the respective home shell
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => role == UserRole.worker
            ? const WorkerHomeShell()
            : const HomeDashboard(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 12),
              Text(
                'Join Tiro App',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Choose Your Role',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'You can switch between roles anytime',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 40),
              _RoleCard(
                icon: Icons.work_outline,
                title: 'Continue as Worker',
                subtitle: 'Offer your skills and find job opportunities',
                color: AppColors.primary,
                onTap: () => _selectRole(context, UserRole.worker),
              ),
              const SizedBox(height: 20),
              _RoleCard(
                icon: Icons.people_outline,
                title: 'Continue as Client',
                subtitle: 'Find and hire trusted workers for your needs',
                color: AppColors.accent,
                onTap: () => _selectRole(context, UserRole.client),
              ),
              const Spacer(),
              Text(
                'You can switch roles from your profile settings anytime',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 40),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
