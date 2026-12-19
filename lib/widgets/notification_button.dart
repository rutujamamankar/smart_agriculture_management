import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class NotificationButton
    extends StatelessWidget {
  const NotificationButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            shape:
            RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(22),
            ),

            title: const Row(
              children: [
                Icon(
                  Icons
                      .notifications_active_rounded,
                  color:
                  AppColors.primary,
                ),
                SizedBox(width: 8),
                Text('Notifications'),
              ],
            ),

            content: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(
                    Icons.water_drop,
                    color: AppColors.info,
                  ),
                  title: Text(
                    'Irrigation reminder',
                  ),
                  subtitle: Text(
                    'Wheat field watering at 6:00 PM',
                  ),
                ),

                ListTile(
                  leading: Icon(
                    Icons.cloud,
                    color: AppColors.warning,
                  ),
                  title: Text(
                    'Weather alert',
                  ),
                  subtitle: Text(
                    'Light rain expected tomorrow',
                  ),
                ),

                ListTile(
                  leading: Icon(
                    Icons.grass,
                    color: AppColors.success,
                  ),
                  title: Text(
                    'Crop update',
                  ),
                  subtitle: Text(
                    'Tomato crop is ready for harvest',
                  ),
                ),
              ],
            ),

            actions: [
              TextButton(
                onPressed: () =>
                    Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        );
      },

      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(
            Icons.notifications_none_rounded,
          ),

          Positioned(
            right: -1,
            top: -1,
            child: Container(
              width: 8,
              height: 8,
              decoration:
              const BoxDecoration(
                color: AppColors.error,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}