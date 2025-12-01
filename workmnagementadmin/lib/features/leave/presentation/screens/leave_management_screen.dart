import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:workmnagementadmin/core/theme/app_theme.dart';
import 'package:workmnagementadmin/features/leave/domain/models/leave_request.dart';

class LeaveManagementScreen extends StatefulWidget {
  const LeaveManagementScreen({super.key});

  @override
  State<LeaveManagementScreen> createState() => _LeaveManagementScreenState();
}

class _LeaveManagementScreenState extends State<LeaveManagementScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();

  final List<LeaveRequest> _requests = List.generate(
    10,
    (index) => LeaveRequest(
      id: 'REQ-$index',
      employeeName: 'Employee $index',
      type: index % 3 == 0
          ? 'WFH'
          : (index % 2 == 0 ? 'Sick Leave' : 'Casual Leave'),
      startDate: DateTime.now().add(Duration(days: index)),
      endDate: DateTime.now().add(Duration(days: index + 2)),
      reason: 'Personal reason',
      status: index % 4 == 0
          ? 'Pending'
          : (index % 3 == 0 ? 'Rejected' : 'Approved'),
    ),
  );

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Leave & WFH Management',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TabBar(
                controller: _tabController,
                isScrollable: true,
                tabs: const [
                  Tab(text: 'Leave Requests'),
                  Tab(text: 'WFH Requests'),
                  Tab(text: 'Team Calendar'),
                ],
                labelColor: theme.primaryColor,
                unselectedLabelColor: Colors.grey,
                indicatorColor: theme.primaryColor,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildRequestList(context, 'Leave'),
                _buildRequestList(context, 'WFH'),
                _buildCalendarView(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestList(BuildContext context, String filterType) {
    final theme = Theme.of(context);
    final filteredRequests = _requests.where((r) {
      if (filterType == 'WFH') return r.type == 'WFH';
      return r.type != 'WFH';
    }).toList();

    return Card(
      child: ListView.separated(
        itemCount: filteredRequests.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final request = filteredRequests[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: theme.primaryColor.withOpacity(0.1),
              child: Text(request.employeeName[0]),
            ),
            title: Text(
              request.employeeName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${request.type} • ${request.startDate.toString().split(' ')[0]} to ${request.endDate.toString().split(' ')[0]}',
                ),
                Text(
                  request.reason,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: request.statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    request.status,
                    style: TextStyle(
                      color: request.statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (request.status == 'Pending') ...[
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const Icon(Icons.check, color: Colors.green),
                    onPressed: () {},
                    tooltip: 'Approve',
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.red),
                    onPressed: () {},
                    tooltip: 'Reject',
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCalendarView(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TableCalendar(
              firstDay: DateTime.utc(2020, 10, 16),
              lastDay: DateTime.utc(2030, 3, 14),
              focusedDay: _focusedDay,
              calendarFormat: _calendarFormat,
              onFormatChanged: (format) {
                setState(() {
                  _calendarFormat = format;
                });
              },
              onPageChanged: (focusedDay) {
                _focusedDay = focusedDay;
              },
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: theme.primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  Text(
                    'On Leave Today',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ListTile(
                    leading: const CircleAvatar(child: Text('A')),
                    title: const Text('Alice Johnson'),
                    subtitle: const Text('Sick Leave'),
                    trailing: Chip(
                      label: const Text('Approved'),
                      backgroundColor: Colors.green.withOpacity(0.1),
                    ),
                  ),
                  ListTile(
                    leading: const CircleAvatar(child: Text('B')),
                    title: const Text('Bob Smith'),
                    subtitle: const Text('Casual Leave'),
                    trailing: Chip(
                      label: const Text('Approved'),
                      backgroundColor: Colors.green.withOpacity(0.1),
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
}
