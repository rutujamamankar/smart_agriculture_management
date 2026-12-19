import 'package:flutter/material.dart';
import '../services/session_service.dart';
import '../theme/app_colors.dart';
class ProfileMenu extends StatelessWidget {
  final VoidCallback onLogout;

  const ProfileMenu({
    super.key,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final name =
    SessionService.name.isEmpty
        ? 'User'
        : SessionService.name;

    return PopupMenuButton<String>(
      tooltip: 'Profile',

      onSelected: (value) {
        if (value == 'profile') {
          _showProfile(context);
        }

        if (value == 'logout') {
          onLogout();
        }
      },

      itemBuilder: (_) => [
        PopupMenuItem<String>(
          enabled: false,
          child: SizedBox(
            width: 250,
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor:
                  AppColors.lightGreen,
                  child: Text(
                    name
                        .substring(0, 1)
                        .toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style:
                        const TextStyle(
                          fontWeight:
                          FontWeight.w700,
                        ),
                      ),
                      Text(
                        SessionService.email,
                        overflow:
                        TextOverflow.ellipsis,
                        style:
                        const TextStyle(
                          fontSize: 11,
                          color:
                          AppColors
                              .textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const PopupMenuDivider(),

        const PopupMenuItem(
          value: 'profile',
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading:
            Icon(Icons.person_outline),
            title: Text('My Profile'),
          ),
        ),

        const PopupMenuItem(
          value: 'logout',
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading:
            Icon(Icons.logout_rounded),
            title: Text('Logout'),
          ),
        ),
      ],
    );
  }

  void _showProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),

        title: const Row(
          children: [
            Icon(
              Icons.account_circle_rounded,
              color: AppColors.primary,
            ),
            SizedBox(width: 8),
            Text('Profile Details'),
          ],
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            _row(
              'Full Name',
              SessionService.name,
            ),
            _row(
              'Email',
              SessionService.email,
            ),
            _row(
              'Password',
              '••••••••',
            ),
            _row(
              'Phone',
              SessionService.phone,
            ),
            _row(
              'Farm',
              SessionService.farmName,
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
  }

  Widget _row(
      String label,
      String value,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 85,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight:
                FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value.isEmpty
                  ? 'Not provided'
                  : value,
              style: const TextStyle(
                fontSize: 13,
                color:
                AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}