import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:workmnagementadmin/core/theme/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  final Widget child;
  const DashboardScreen({super.key, required this.child});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  bool _isExtended = true;

  final List<NavigationDestination> _destinations = [
    const NavigationDestination(
      icon: Icon(Icons.dashboard_outlined),
      selectedIcon: Icon(Icons.dashboard),
      label: 'Dashboard',
    ),
    const NavigationDestination(
      icon: Icon(Icons.people_outline),
      selectedIcon: Icon(Icons.people),
      label: 'Employees',
    ),
    const NavigationDestination(
      icon: Icon(Icons.calendar_month_outlined),
      selectedIcon: Icon(Icons.calendar_month),
      label: 'Shifts',
    ),
    const NavigationDestination(
      icon: Icon(Icons.access_time),
      selectedIcon: Icon(Icons.access_time_filled),
      label: 'Attendance',
    ),
    const NavigationDestination(
      icon: Icon(Icons.bar_chart_outlined),
      selectedIcon: Icon(Icons.bar_chart),
      label: 'Productivity',
    ),
    const NavigationDestination(
      icon: Icon(Icons.folder_outlined),
      selectedIcon: Icon(Icons.folder),
      label: 'Projects',
    ),
    const NavigationDestination(
      icon: Icon(Icons.beach_access_outlined),
      selectedIcon: Icon(Icons.beach_access),
      label: 'Leave & WFH',
    ),
    const NavigationDestination(
      icon: Icon(Icons.description_outlined),
      selectedIcon: Icon(Icons.description),
      label: 'Reports',
    ),
    const NavigationDestination(
      icon: Icon(Icons.notifications_outlined),
      selectedIcon: Icon(Icons.notifications),
      label: 'Notifications',
    ),
    const NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: 'Settings',
    ),
    const NavigationDestination(
      icon: Icon(Icons.history_outlined),
      selectedIcon: Icon(Icons.history),
      label: 'Audit Logs',
    ),
  ];

  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
    switch (index) {
      case 0:
        context.go('/dashboard');
        break;
      case 1:
        context.go('/employees');
        break;
      case 2:
        context.go('/shifts');
        break;
      case 3:
        context.go('/attendance');
        break;
      case 4:
        context.go('/productivity');
        break;
      case 5:
        context.go('/projects');
        break;
      case 6:
        context.go('/leave');
        break;
      case 7:
        context.go('/reports');
        break;
      case 8:
        context.go('/notifications');
        break;
      case 9:
        context.go('/settings');
        break;
      case 10:
        context.go('/audit');
        break;
      // Add other cases
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Row(
        children: [
          // Side Navigation Rail
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onDestinationSelected,
            extended: _isExtended,
            backgroundColor: isDark ? AppTheme.darkSurface : Colors.white,
            selectedIconTheme: IconThemeData(color: theme.primaryColor),
            selectedLabelTextStyle: TextStyle(
              color: theme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
            unselectedIconTheme: IconThemeData(
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
            unselectedLabelTextStyle: TextStyle(
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
            leading: Column(
              children: [
                const SizedBox(height: 16),
                IconButton(
                  icon: Icon(_isExtended ? Icons.menu_open : Icons.menu),
                  onPressed: () {
                    setState(() {
                      _isExtended = !_isExtended;
                    });
                  },
                ),
                const SizedBox(height: 16),
                if (_isExtended)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.admin_panel_settings,
                          color: theme.primaryColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'WorkManager',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (!_isExtended)
                  Icon(Icons.admin_panel_settings, color: theme.primaryColor),
                const SizedBox(height: 16),
              ],
            ),
            destinations: _destinations.map((d) {
              return NavigationRailDestination(
                icon: d.icon,
                selectedIcon: d.selectedIcon,
                label: Text(d.label),
              );
            }).toList(),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          // Main Content
          Expanded(
            child: Column(
              children: [
                // Top Bar
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  color: isDark ? AppTheme.darkSurface : Colors.white,
                  child: Row(
                    children: [
                      // Global Search
                      Expanded(
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 400),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppTheme.darkBackground
                                : Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search employees, projects...',
                              prefixIcon: const Icon(Icons.search),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      // Actions
                      IconButton(
                        icon: const Icon(
                          Icons.wb_sunny_outlined,
                        ), // Toggle placeholder
                        onPressed: () {
                          // TODO: Implement theme toggle
                        },
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.notifications_outlined),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 16),
                      // Profile
                      CircleAvatar(
                        backgroundColor: theme.primaryColor.withOpacity(0.1),
                        child: Text(
                          'AD',
                          style: TextStyle(color: theme.primaryColor),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                // Page Content
                Expanded(child: widget.child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
