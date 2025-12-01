import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:workmnagementemployee/features/auth/presentation/screens/login_screen.dart';
import 'package:workmnagementemployee/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:workmnagementemployee/features/dashboard/presentation/screens/dashboard_overview_screen.dart';
import 'package:workmnagementemployee/features/time_tracking/presentation/screens/time_tracking_screen.dart';
import 'package:workmnagementemployee/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:workmnagementemployee/features/leave/presentation/screens/leave_screen.dart';
import 'package:workmnagementemployee/features/stats/presentation/screens/stats_screen.dart';
import 'package:workmnagementemployee/features/settings/presentation/screens/settings_screen.dart';
import 'package:workmnagementemployee/features/notifications/presentation/screens/notification_screen.dart';
import 'package:workmnagementemployee/features/focus_mode/presentation/screens/focus_mode_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return DashboardScreen(child: child);
      },
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardOverviewScreen(),
        ),
        GoRoute(
          path: '/time-tracking',
          builder: (context, state) => const TimeTrackingScreen(),
        ),
        GoRoute(
          path: '/tasks',
          builder: (context, state) => const TasksScreen(),
        ),
        GoRoute(
          path: '/leave',
          builder: (context, state) => const LeaveScreen(),
        ),
        GoRoute(
          path: '/stats',
          builder: (context, state) => const StatsScreen(),
        ),
        GoRoute(
          path: '/focus-mode',
          builder: (context, state) => const FocusModeScreen(),
        ),
        GoRoute(
          path: '/notifications',
          builder: (context, state) => const NotificationScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);
