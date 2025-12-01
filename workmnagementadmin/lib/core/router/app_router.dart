import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:workmnagementadmin/features/auth/presentation/screens/login_screen.dart';
import 'package:workmnagementadmin/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:workmnagementadmin/features/dashboard/presentation/screens/dashboard_overview_screen.dart';
import 'package:workmnagementadmin/features/employees/presentation/screens/employee_list_screen.dart';
import 'package:workmnagementadmin/features/employees/presentation/screens/employee_detail_screen.dart';
import 'package:workmnagementadmin/features/shifts/presentation/screens/shift_management_screen.dart';
import 'package:workmnagementadmin/features/attendance/presentation/screens/attendance_screen.dart';
import 'package:workmnagementadmin/features/productivity/presentation/screens/productivity_screen.dart';
import 'package:workmnagementadmin/features/projects/presentation/screens/project_list_screen.dart';
import 'package:workmnagementadmin/features/projects/presentation/screens/project_detail_screen.dart';
import 'package:workmnagementadmin/features/leave/presentation/screens/leave_management_screen.dart';
import 'package:workmnagementadmin/features/reports/presentation/screens/reports_screen.dart';
import 'package:workmnagementadmin/features/notifications/presentation/screens/notification_screen.dart';
import 'package:workmnagementadmin/features/settings/presentation/screens/settings_screen.dart';
import 'package:workmnagementadmin/features/audit/presentation/screens/audit_log_screen.dart';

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
          path: '/employees',
          builder: (context, state) => const EmployeeListScreen(),
          routes: [
            GoRoute(
              path: ':id',
              builder: (context, state) {
                final id = state.pathParameters['id']!;
                return EmployeeDetailScreen(employeeId: id);
              },
            ),
          ],
        ),
        GoRoute(
          path: '/shifts',
          builder: (context, state) => const ShiftManagementScreen(),
        ),
        GoRoute(
          path: '/attendance',
          builder: (context, state) => const AttendanceScreen(),
        ),
        GoRoute(
          path: '/productivity',
          builder: (context, state) => const ProductivityScreen(),
        ),
        GoRoute(
          path: '/projects',
          builder: (context, state) => const ProjectListScreen(),
          routes: [
            GoRoute(
              path: ':id',
              builder: (context, state) {
                final id = state.pathParameters['id']!;
                return ProjectDetailScreen(projectId: id);
              },
            ),
          ],
        ),
        GoRoute(
          path: '/leave',
          builder: (context, state) => const LeaveManagementScreen(),
        ),
        GoRoute(
          path: '/reports',
          builder: (context, state) => const ReportsScreen(),
        ),
        GoRoute(
          path: '/notifications',
          builder: (context, state) => const NotificationScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
        GoRoute(
          path: '/audit',
          builder: (context, state) => const AuditLogScreen(),
        ),
      ],
    ),
  ],
);
