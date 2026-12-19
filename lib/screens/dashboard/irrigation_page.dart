import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class IrrigationPage extends StatelessWidget {
  const IrrigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Irrigation',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Monitor water usage and irrigation schedules',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 18),

                if (width >= 600)
                  Row(
                    children: [
                      Expanded(child: _statCard(
                        'Water Used',
                        '12,450 L',
                        Icons.water_drop_outlined,
                        AppColors.info,
                      )),
                      const SizedBox(width: 12),
                      Expanded(child: _statCard(
                        'Efficiency',
                        '82%',
                        Icons.speed,
                        AppColors.primary,
                      )),
                      const SizedBox(width: 12),
                      Expanded(child: _statCard(
                        'Active Zones',
                        '06',
                        Icons.grass,
                        AppColors.teal,
                      )),
                    ],
                  )
                else
                  Row(
                    children: [
                      Expanded(child: _statCard(
                        'Water Used',
                        '12,450 L',
                        Icons.water_drop_outlined,
                        AppColors.info,
                      )),
                      const SizedBox(width: 10),
                      Expanded(child: _statCard(
                        'Efficiency',
                        '82%',
                        Icons.speed,
                        AppColors.primary,
                      )),
                    ],
                  ),

                const SizedBox(height: 18),

                _sectionCard(
                  title: 'Today\'s Schedule',
                  children: [
                    _schedule(
                      'Green Valley Farm',
                      '06:30 AM',
                      'Wheat Field',
                      'Completed',
                    ),
                    _schedule(
                      'Sunrise Farm',
                      '09:00 AM',
                      'Cotton Field',
                      'Running',
                    ),
                    _schedule(
                      'River Side Farm',
                      '05:30 PM',
                      'Soybean Field',
                      'Scheduled',
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _statCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .10),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: color, size: 21),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  Widget _schedule(
      String farm,
      String time,
      String field,
      String status,
      ) {
    Color statusColor = AppColors.textMuted;

    if (status == 'Completed') {
      statusColor = AppColors.success;
    } else if (status == 'Running') {
      statusColor = AppColors.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.divider),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.mint,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.water_drop,
              color: AppColors.teal,
              size: 19,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  farm,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '$field • $time',
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            status,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }
}