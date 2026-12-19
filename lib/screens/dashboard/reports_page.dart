import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final reports = [
      {
        'title': 'Monthly Farm Report',
        'subtitle': 'September 2026',
        'icon': Icons.description_outlined,
      },
      {
        'title': 'Crop Health Report',
        'subtitle': 'Latest crop analysis',
        'icon': Icons.eco_outlined,
      },
      {
        'title': 'Irrigation Report',
        'subtitle': 'Water usage summary',
        'icon': Icons.water_drop_outlined,
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Reports',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'View and manage farm reports',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 18),
            ...reports.map(
                  (report) => Padding(
                padding: const EdgeInsets.only(bottom: 11),
                child: _reportCard(context, report),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _reportCard(
      BuildContext context,
      Map<String, dynamic> report,
      ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.lightGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              report['icon'],
              color: AppColors.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  report['title'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  report['subtitle'],
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'View',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${report['title']} opened'),
                ),
              );
            },
            icon: const Icon(
              Icons.visibility_outlined,
              size: 20,
            ),
          ),
          IconButton(
            tooltip: 'Download',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${report['title']} download started'),
                ),
              );
            },
            icon: const Icon(
              Icons.download_outlined,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}