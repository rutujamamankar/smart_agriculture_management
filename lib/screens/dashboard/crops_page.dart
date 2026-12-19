import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class CropsPage extends StatefulWidget {
  const CropsPage({super.key});

  @override
  State<CropsPage> createState() => _CropsPageState();
}

class _CropsPageState extends State<CropsPage> {
  final List<Map<String, dynamic>> _crops = [
    {
      'name': 'Wheat',
      'farm': 'Green Valley Farm',
      'area': '8 Acres',
      'health': 0.88,
      'icon': Icons.grass,
    },
    {
      'name': 'Cotton',
      'farm': 'Sunrise Farm',
      'area': '6 Acres',
      'health': 0.76,
      'icon': Icons.local_florist,
    },
    {
      'name': 'Soybean',
      'farm': 'River Side Farm',
      'area': '5 Acres',
      'health': 0.64,
      'icon': Icons.eco,
    },
    {
      'name': 'Tomato',
      'farm': 'Green Valley Farm',
      'area': '3 Acres',
      'health': 0.91,
      'icon': Icons.spa,
    },
  ];

  void _addCrop() {
    final cropController = TextEditingController();
    final areaController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text(
          'Add Crop',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: cropController,
              decoration: const InputDecoration(
                labelText: 'Crop Name',
                prefixIcon: Icon(Icons.eco_outlined),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: areaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Area',
                suffixText: 'Acres',
                prefixIcon: Icon(Icons.square_foot),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (cropController.text.trim().isEmpty) return;

              setState(() {
                _crops.add({
                  'name': cropController.text.trim(),
                  'farm': 'Green Valley Farm',
                  'area': areaController.text.trim().isEmpty
                      ? '0 Acres'
                      : '${areaController.text.trim()} Acres',
                  'health': 0.80,
                  'icon': Icons.eco,
                });
              });

              Navigator.pop(context);
            },
            child: const Text('Add Crop'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          int columns = 1;

          if (width >= 1200) {
            columns = 4;
          } else if (width >= 800) {
            columns = 3;
          } else if (width >= 500) {
            columns = 2;
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(width < 600 ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Crops',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Track crop health and production',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _addCrop,
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Add Crop'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 42),
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _crops.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 1.45,
                  ),
                  itemBuilder: (_, index) => _cropCard(_crops[index]),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _cropCard(Map<String, dynamic> crop) {
    final double health = crop['health'];

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .035),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.lightGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  crop['icon'],
                  color: AppColors.primary,
                  size: 22,
                ),
              ),
              const Spacer(),
              Text(
                '${(health * 100).round()}%',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.success,
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Text(
            crop['name'],
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            crop['farm'],
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              const Icon(
                Icons.square_foot,
                size: 14,
                color: AppColors.textMuted,
              ),
              const SizedBox(width: 4),
              Text(
                crop['area'],
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: health,
              minHeight: 6,
              backgroundColor: AppColors.lightGreen,
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}