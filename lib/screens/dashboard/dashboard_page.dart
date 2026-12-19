import 'package:flutter/material.dart';
import '../../services/session_service.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_sidebar.dart';
import '../../widgets/mobile_bottom_nav.dart';
import '../../widgets/profile_menu.dart';
import '../../widgets/notification_button.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/production_chart.dart';
import '../../widgets/page_header.dart';
import 'analytics_page.dart';
import 'crops_page.dart';
import 'farmers_page.dart';
import 'farms_page.dart';
import 'irrigation_page.dart';
import 'reports_page.dart';
import 'settings_page.dart';
import 'weather_page.dart';
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() =>
      _DashboardPageState();
}

class _DashboardPageState
    extends State<DashboardPage> {
  int _index = 0;

  final _scaffold =
  GlobalKey<ScaffoldState>();

  final titles = const [
    'Dashboard',
    'Farms',
    'Crops',
    'Farmers',
    'Irrigation',
    'Weather',
    'Analytics',
    'Reports',
    'Settings',
  ];

  final subtitles = const [
    'Smart Agriculture Management System',
    'Manage and monitor your farms',
    'Track crop growth, health and harvest',
    'Manage farmers and field staff',
    'Monitor irrigation schedules and water efficiency',
    'Weather conditions and forecasts',
    'Analyze production and resource usage',
    'Review agricultural reports',
    'Manage your AgriNova preferences',
  ];

  void _select(int index) {
    setState(() {
      _index = index;
    });
  }

  Future<void> _logout() async {
    final confirm =
        await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            shape:
            RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(
                20,
              ),
            ),

            title:
            const Text('Logout?'),

            content: const Text(
              'Are you sure you want to logout from AgriNova?',
            ),

            actions: [
              SizedBox(
                width: 105,
                child: OutlinedButton(
                  onPressed: () =>
                      Navigator.pop(
                        context,
                        false,
                      ),
                  child:
                  const Text('Cancel'),
                ),
              ),

              const SizedBox(width: 8),

              SizedBox(
                width: 105,
                child:
                ElevatedButton(
                  onPressed: () =>
                      Navigator.pop(
                        context,
                        true,
                      ),
                  child:
                  const Text('Logout'),
                ),
              ),
            ],
          ),
        ) ??
            false;

    if (!confirm || !mounted) {
      return;
    }

    SessionService.logout();

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/login',
          (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width =
        MediaQuery.sizeOf(context).width;

    final mobile = width < 650;
    final desktop = width >= 900;

    final content = _content();

    if (desktop) {
      return Scaffold(
        backgroundColor:
        AppColors.background,

        body: Row(
          children: [
            AppSidebar(
              selectedIndex: _index,
              onItemSelected: _select,
              onLogout: _logout,
            ),

            Expanded(
              child: _body(
                content,
                false,
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      key: _scaffold,

      drawer: Drawer(
        width: 270,
        child: AppSidebar(
          selectedIndex: _index,
          onItemSelected: (index) {
            Navigator.pop(context);
            _select(index);
          },
          onLogout: _logout,
        ),
      ),

      backgroundColor:
      AppColors.background,

      body: _body(
        content,
        true,
      ),

      bottomNavigationBar: mobile
          ? MobileBottomNav(
        selectedIndex: _index,
        onSelected: (index) {
          if (index == 3) {
            _moreMenu();
          } else {
            _select(index);
          }
        },
      )
          : null,
    );
  }

  Widget _body(
      Widget content,
      bool mobile,
      ) {
    return SafeArea(
      child: Column(
        children: [
          _topBar(mobile),

          Expanded(
            child: AnimatedSwitcher(
              duration:
              const Duration(
                milliseconds: 250,
              ),
              child: KeyedSubtree(
                key: ValueKey(_index),
                child: content,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBar(bool mobile) {
    return Container(
      height: 76,

      padding:
      const EdgeInsets.symmetric(
        horizontal: 18,
      ),

      decoration:
      const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.divider,
          ),
        ),
      ),

      child: Row(
        children: [
          if (mobile)
            IconButton(
              onPressed: () {
                _scaffold.currentState
                    ?.openDrawer();
              },
              icon: const Icon(
                Icons.menu_rounded,
              ),
            ),

          if (mobile)
            const SizedBox(width: 2),

          Expanded(
            child: Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  titles[_index],
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),

                Text(
                  subtitles[_index],
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color:
                    AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const NotificationButton(),

          const SizedBox(width: 4),

          ProfileMenu(
            onLogout: _logout,
          ),
        ],
      ),
    );
  }

  Widget _content() {
    switch (_index) {
      case 1:
        return const FarmsPage();

      case 2:
        return const CropsPage();

      case 3:
        return const FarmersPage();

      case 4:
        return const IrrigationPage();

      case 5:
        return const WeatherPage();

      case 6:
        return const AnalyticsPage();

      case 7:
        return const ReportsPage();

      case 8:
        return const SettingsPage();

      default:
        return _dashboard();
    }
  }

  Widget _dashboard() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns =
        constraints.maxWidth >= 1200
            ? 4
            : constraints.maxWidth >= 700
            ? 2
            : 2;

        return SingleChildScrollView(
          padding: EdgeInsets.all(
            constraints.maxWidth < 600
                ? 16
                : 24,
          ),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              PageHeader(
                title:
                'Good morning, ${SessionService.name.isEmpty ? 'Farmer' : SessionService.name.split(' ').first} ',
                subtitle:
                'Here is what is happening across your farms today.',
              ),

              _welcome(),

              const SizedBox(height: 18),

              GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio:
                constraints.maxWidth <
                    700
                    ? 1.9
                    : 2.25,
                children: const [
                  StatCard(
                    title: 'Total Farms',
                    value: '12',
                    icon: Icons
                        .agriculture_rounded,
                  ),
                  StatCard(
                    title: 'Total Crops',
                    value: '28',
                    icon:
                    Icons.grass_rounded,
                    iconColor:
                    AppColors.success,
                  ),
                  StatCard(
                    title: 'Farmers',
                    value: '08',
                    icon: Icons
                        .people_alt_rounded,
                    iconColor:
                    AppColors.teal,
                  ),
                  StatCard(
                    title: 'Production',
                    value: '4.8',
                    unit: 'T',
                    icon: Icons
                        .inventory_2_rounded,
                    iconColor:
                    AppColors.warning,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              LayoutBuilder(
                builder:
                    (context, inner) {
                  if (inner.maxWidth >=
                      900) {
                    return Row(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [
                        const Expanded(
                          flex: 3,
                          child:
                          ProductionChart(),
                        ),

                        const SizedBox(
                          width: 16,
                        ),

                        Expanded(
                          flex: 2,
                          child:
                          _performance(),
                        ),
                      ],
                    );
                  }

                  return Column(
                    children: [
                      const ProductionChart(),

                      const SizedBox(
                        height: 16,
                      ),

                      _performance(),
                    ],
                  );
                },
              ),

              const SizedBox(height: 18),

              _activities(),
            ],
          ),
        );
      },
    );
  }

  Widget _welcome() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        gradient:
        const LinearGradient(
          colors: [
            AppColors.primaryDark,
            AppColors.teal,
          ],
        ),
        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white
                  .withValues(alpha: .14),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.eco_rounded,
              color: Colors.white,
              size: 29,
            ),
          ),

          const SizedBox(width: 14),

          const Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  'Smart farming at a glance',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  'Monitor crops, water, weather and farm performance from one place.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _performance() {
    return _panel(
      'Farm Performance',
      Column(
        children: [
          _progress('Wheat', .82),
          _progress('Cotton', .68),
          _progress('Soybean', .74),
          _progress('Tomato', .91),
        ],
      ),
    );
  }

  Widget _progress(
      String name,
      double value,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 13),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ),

              Text(
                '${(value * 100).round()}%',
                style: const TextStyle(
                  fontSize: 11,
                  color:
                  AppColors.textSecondary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          ClipRRect(
            borderRadius:
            BorderRadius.circular(8),
            child:
            LinearProgressIndicator(
              value: value,
              minHeight: 7,
              backgroundColor:
              AppColors.lightGreen,
              color:
              AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _activities() {
    return _panel(
      'Recent Activities',
      const Column(
        children: [
          ListTile(
            contentPadding:
            EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor:
              AppColors.lightGreen,
              child: Icon(
                Icons.water_drop,
                color: AppColors.info,
              ),
            ),
            title: Text(
              'Irrigation completed',
              style: TextStyle(
                fontSize: 13,
                fontWeight:
                FontWeight.w700,
              ),
            ),
            subtitle: Text(
              'Wheat field • 2,400 L used',
              style:
              TextStyle(fontSize: 11),
            ),
          ),

          ListTile(
            contentPadding:
            EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor:
              AppColors.mint,
              child: Icon(
                Icons.grass,
                color: AppColors.success,
              ),
            ),
            title: Text(
              'Crop health updated',
              style: TextStyle(
                fontSize: 13,
                fontWeight:
                FontWeight.w700,
              ),
            ),
            subtitle: Text(
              'Tomato crop • Healthy',
              style:
              TextStyle(fontSize: 11),
            ),
          ),

          ListTile(
            contentPadding:
            EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor:
              Color(0xFFFFF3CD),
              child: Icon(
                Icons.cloud,
                color: AppColors.warning,
              ),
            ),
            title: Text(
              'Weather alert received',
              style: TextStyle(
                fontSize: 13,
                fontWeight:
                FontWeight.w700,
              ),
            ),
            subtitle: Text(
              'Light rain expected tomorrow',
              style:
              TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _panel(
      String title,
      Widget child,
      ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight:
              FontWeight.w800,
            ),
          ),

          const SizedBox(height: 14),

          child,
        ],
      ),
    );
  }

  void _moreMenu() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (_) {
        final icons = [
          Icons.people_alt_rounded,
          Icons.water_drop_rounded,
          Icons.cloud_rounded,
          Icons.analytics_rounded,
          Icons.description_rounded,
          Icons.settings_rounded,
        ];

        return SafeArea(
          child: GridView.count(
            shrinkWrap: true,
            crossAxisCount: 3,
            padding:
            const EdgeInsets.all(18),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,

            children:
            List.generate(6, (n) {
              final index = n + 3;

              return InkWell(
                onTap: () {
                  Navigator.pop(context);
                  _select(index);
                },

                child: Container(
                  decoration:
                  BoxDecoration(
                    color:
                    AppColors.paleGreen,
                    borderRadius:
                    BorderRadius.circular(
                      16,
                    ),
                  ),

                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .center,
                    children: [
                      Icon(
                        icons[n],
                        color:
                        AppColors.primary,
                      ),

                      const SizedBox(
                        height: 6,
                      ),

                      Text(
                        titles[index],
                        style:
                        const TextStyle(
                          fontSize: 11,
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}