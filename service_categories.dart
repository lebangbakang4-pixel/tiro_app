import 'package:flutter/material.dart';
import '../theme/colors.dart';

class ServiceCategories extends StatelessWidget {
  const ServiceCategories({super.key});

  final List<String> categories = const [
    'Plumbing',
    'Electrical',
    'Cleaning',
    'Painting',
    'Carpentry',
    'Gardening',
    'Mechanics',
    'Beauty',
    'Tutoring',
    'Welders',
    'Bricklayers',
    'Tilers',
    'Security Guards',
    'Babysitters',
    'Photographers',
    'Event Decorators',
  ];

  int _getWorkerCount(String category) {
    switch (category) {
      case 'Plumbing': return 203;
      case 'Electrical': return 167;
      case 'Cleaning': return 100;
      case 'Painting': return 145;
      case 'Carpentry': return 134;
      case 'Gardening': return 146;
      case 'Mechanics': return 178;
      case 'Beauty': return 134;
      case 'Tutoring': return 167;
      case 'Security Guards': return 189;
      case 'Babysitters': return 341;
      default: return 85;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Plumbing': return Icons.plumbing_outlined;
      case 'Electrical': return Icons.electrical_services_outlined;
      case 'Cleaning': return Icons.cleaning_services_outlined;
      case 'Painting': return Icons.format_paint_outlined;
      case 'Carpentry': return Icons.handyman_outlined;
      case 'Gardening': return Icons.grass_outlined;
      case 'Mechanics': return Icons.car_repair_outlined;
      case 'Beauty': return Icons.face_outlined;
      case 'Tutoring': return Icons.school_outlined;
      case 'Security Guards': return Icons.security_outlined;
      case 'Babysitters': return Icons.child_care_outlined;
      case 'Photographers': return Icons.camera_alt_outlined;
      case 'Event Decorators': return Icons.celebration_outlined;
      default: return Icons.miscellaneous_services_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.onyxSurface,
        elevation: 0,
        title: const Text('All Categories'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.onyxSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.onyxBorder),
              ),
              child: const TextField(
                style: TextStyle(color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Search for a service...',
                  hintStyle: TextStyle(color: AppColors.textMuted),
                  prefixIcon: Icon(Icons.search, color: AppColors.primary),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.0,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Container(
                  decoration: BoxDecoration(
                    color: AppColors.onyxSurface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.onyxBorder),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {},
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(_getCategoryIcon(category), size: 32, color: AppColors.primary),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          category,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_getWorkerCount(category)} Workers',
                          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
