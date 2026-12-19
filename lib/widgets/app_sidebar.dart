import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final VoidCallback onLogout;

  const AppSidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.onLogout,
  });

  static const items = [
    ('Dashboard', Icons.dashboard_rounded),
    ('Farms', Icons.agriculture_rounded),
    ('Crops', Icons.grass_rounded),
    ('Farmers', Icons.people_alt_rounded),
    ('Irrigation', Icons.water_drop_rounded),
    ('Weather', Icons.cloud_rounded),
    ('Analytics', Icons.analytics_rounded),
    ('Reports', Icons.description_rounded),
    ('Settings', Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primaryDark,
            AppColors.primary,
            AppColors.teal,
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _brand(),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                children: List.generate(
                  items.length,
                      (i) => _item(
                    i,
                    items[i].$1,
                    items[i].$2,
                  ),
                ),
              ),
            ),

            Padding(
              padding:
              const EdgeInsets.fromLTRB(
                12,
                4,
                12,
                18,
              ),
              child: Column(
                children: [
                  Divider(
                    color: Colors.white
                        .withValues(alpha: .15),
                  ),

                  ListTile(
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                        14,
                      ),
                    ),
                    onTap: onLogout,
                    leading: const Icon(
                      Icons.logout_rounded,
                      color: Colors.white70,
                    ),
                    title: const Text(
                      'Logout',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                    dense: true,
                  ),

                  const Text(
                    'AgriNova • Smart Farming',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _brand() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        22,
        18,
        10,
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.circular(18),
            ),
            child: ClipRRect(
              borderRadius:
              BorderRadius.circular(13),
              child: Image.asset(
                'lib/assets/images/agrinova_logo.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  'AgriNova',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Smart Farming',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
      int index,
      String title,
      IconData icon,
      ) {
    final selected =
        selectedIndex == index;

    return Padding(
      padding:
      const EdgeInsets.only(bottom: 5),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius:
          BorderRadius.circular(14),
          onTap: () =>
              onItemSelected(index),
          child: AnimatedContainer(
            duration:
            const Duration(milliseconds: 180),
            padding:
            const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? Colors.white
                  .withValues(alpha: .18)
                  : Colors.transparent,
              borderRadius:
              BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: Colors.white
                      .withValues(
                    alpha:
                    selected ? 1 : .72,
                  ),
                  size: 21,
                ),

                const SizedBox(width: 13),

                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Colors.white
                          .withValues(
                        alpha:
                        selected ? 1 : .78,
                      ),
                      fontWeight: selected
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ),

                if (selected)
                  Container(
                    width: 4,
                    height: 22,
                    decoration:
                    BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(
                        4,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}