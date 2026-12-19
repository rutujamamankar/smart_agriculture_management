import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class FarmersPage extends StatelessWidget {
  const FarmersPage({super.key});

  final List<Map<String, String>> farmers = const [
    {
      'name': 'Ramesh Patil',
      'role': 'Farm Manager',
      'farm': 'Green Valley Farm',
      'phone': '+91 98765 43210',
    },
    {
      'name': 'Suresh Deshmukh',
      'role': 'Field Supervisor',
      'farm': 'Sunrise Farm',
      'phone': '+91 98765 12345',
    },
    {
      'name': 'Anita Sharma',
      'role': 'Crop Specialist',
      'farm': 'River Side Farm',
      'phone': '+91 98765 67890',
    },
    {
      'name': 'Vijay More',
      'role': 'Field Worker',
      'farm': 'Green Valley Farm',
      'phone': '+91 98765 24680',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          int columns = 1;

          if (width >= 1100) {
            columns = 3;
          } else if (width >= 650) {
            columns = 2;
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(width < 600 ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Farmers',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Manage your farm team',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 18),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: farmers.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: width < 600 ? 1.65 : 1.9,
                  ),
                  itemBuilder: (_, index) => _farmerCard(farmers[index]),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _farmerCard(Map<String, String> farmer) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: AppColors.lightGreen,
            child: Text(
              farmer['name']![0],
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  farmer['name']!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  farmer['role']!,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  farmer['farm']!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  farmer['phone']!,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}