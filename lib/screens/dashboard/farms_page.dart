import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
class FarmsPage extends StatefulWidget {
  const FarmsPage({super.key});

  @override
  State<FarmsPage> createState() => _FarmsPageState();
}

class _FarmsPageState extends State<FarmsPage> {
  final List<Map<String, dynamic>> _farms = [
    {
      'name': 'Green Valley Farm',
      'location': 'Amravati',
      'area': '18 Acres',
      'crop': 'Wheat',
      'status': 'Healthy',
      'icon': Icons.agriculture,
    },
    {
      'name': 'Sunrise Farm',
      'location': 'Akola',
      'area': '12 Acres',
      'crop': 'Cotton',
      'status': 'Healthy',
      'icon': Icons.grass,
    },
    {
      'name': 'River Side Farm',
      'location': 'Washim',
      'area': '9 Acres',
      'crop': 'Soybean',
      'status': 'Needs Attention',
      'icon': Icons.water_drop,
    },
  ];

  void _addFarm() {
    final nameController = TextEditingController();
    final locationController = TextEditingController();
    final areaController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'Add Farm',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Farm Name',
                    prefixIcon: Icon(Icons.home_work_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(
                    labelText: 'Location',
                    prefixIcon: Icon(Icons.location_on_outlined),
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
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty) return;

                setState(() {
                  _farms.add({
                    'name': nameController.text.trim(),
                    'location': locationController.text.trim().isEmpty
                        ? 'Not specified'
                        : locationController.text.trim(),
                    'area': areaController.text.trim().isEmpty
                        ? '0 Acres'
                        : '${areaController.text.trim()} Acres',
                    'crop': 'Not assigned',
                    'status': 'Healthy',
                    'icon': Icons.agriculture,
                  });
                });

                Navigator.pop(context);
              },
              child: const Text('Add Farm'),
            ),
          ],
        );
      },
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
            columns = 3;
          } else if (width >= 700) {
            columns = 2;
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(width < 600 ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(width),
                const SizedBox(height: 18),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _farms.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: width < 600 ? 1.45 : 1.7,
                  ),
                  itemBuilder: (context, index) {
                    return _farmCard(_farms[index]);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _header(double width) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My Farms',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Manage and monitor your farms',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        ElevatedButton.icon(
          onPressed: _addFarm,
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add Farm'),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(0, 42),
            padding: const EdgeInsets.symmetric(horizontal: 14),
          ),
        ),
      ],
    );
  }

  Widget _farmCard(Map<String, dynamic> farm) {
    final bool healthy = farm['status'] == 'Healthy';

    return Container(
      padding: const EdgeInsets.all(16),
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
                  farm['icon'],
                  color: AppColors.primary,
                  size: 22,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: healthy
                      ? AppColors.lightGreen
                      : Colors.orange.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  farm['status'],
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: healthy ? AppColors.success : Colors.orange,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            farm['name'],
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 15,
                color: AppColors.textMuted,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  farm['location'],
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              _smallInfo(Icons.square_foot, farm['area']),
              const SizedBox(width: 14),
              _smallInfo(Icons.eco_outlined, farm['crop']),
            ],
          ),
        ],
      ),
    );
  }

  Widget _smallInfo(IconData icon, String text) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 15, color: AppColors.primary),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}