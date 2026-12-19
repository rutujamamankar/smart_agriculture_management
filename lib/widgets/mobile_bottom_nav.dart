import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MobileBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const MobileBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final value =
    selectedIndex <= 3
        ? selectedIndex
        : 0;

    return NavigationBar(
      selectedIndex: value,

      onDestinationSelected:
      onSelected,

      backgroundColor:
      Colors.white,

      indicatorColor:
      AppColors.lightGreen,

      destinations: const [
        NavigationDestination(
          icon: Icon(
            Icons.dashboard_outlined,
          ),
          selectedIcon: Icon(
            Icons.dashboard_rounded,
          ),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(
            Icons.agriculture_outlined,
          ),
          selectedIcon: Icon(
            Icons.agriculture_rounded,
          ),
          label: 'Farms',
        ),
        NavigationDestination(
          icon: Icon(
            Icons.grass_outlined,
          ),
          selectedIcon: Icon(
            Icons.grass_rounded,
          ),
          label: 'Crops',
        ),
        NavigationDestination(
          icon: Icon(
            Icons.more_horiz_rounded,
          ),
          label: 'More',
        ),
      ],
    );
  }
}