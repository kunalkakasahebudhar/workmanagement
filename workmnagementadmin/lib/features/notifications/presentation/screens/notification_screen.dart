import 'package:flutter/material.dart';
import 'package:workmnagementadmin/core/theme/app_theme.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, dynamic>> _notifications = List.generate(
    10,
    (index) => {
      'id': index,
      'title': 'Notification Title $index',
      'message':
          'This is a detailed message for notification $index. It contains important information.',
      'time': '${index + 1}h ago',
      'type': index % 3 == 0 ? 'Alert' : (index % 2 == 0 ? 'Info' : 'Success'),
      'isRead': index > 3,
    },
  );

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
                'Notifications',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.done_all),
                label: const Text('Mark all as read'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Filters
          Wrap(
            spacing: 12,
            children: [
              _buildFilterChip(context, 'All', true),
              _buildFilterChip(context, 'Unread', false),
              _buildFilterChip(context, 'Alerts', false),
              _buildFilterChip(context, 'Updates', false),
            ],
          ),
          const SizedBox(height: 24),

          // Notification List
          Expanded(
            child: Card(
              child: ListView.separated(
                itemCount: _notifications.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  final notification = _notifications[index];
                  final isRead = notification['isRead'] as bool;
                  final type = notification['type'] as String;

                  Color iconColor;
                  IconData iconData;
                  switch (type) {
                    case 'Alert':
                      iconColor = AppTheme.lightError;
                      iconData = Icons.warning_amber_rounded;
                      break;
                    case 'Success':
                      iconColor = AppTheme.lightSuccess;
                      iconData = Icons.check_circle_outline;
                      break;
                    default:
                      iconColor = Colors.blue;
                      iconData = Icons.info_outline;
                  }

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: iconColor.withOpacity(0.1),
                      child: Icon(iconData, color: iconColor),
                    ),
                    title: Text(
                      notification['title'],
                      style: TextStyle(
                        fontWeight: isRead
                            ? FontWeight.normal
                            : FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(notification['message']),
                        const SizedBox(height: 4),
                        Text(
                          notification['time'],
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    trailing: isRead
                        ? null
                        : Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: theme.primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                    tileColor: isRead
                        ? null
                        : theme.primaryColor.withOpacity(0.02),
                    onTap: () {},
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(BuildContext context, String label, bool isSelected) {
    final theme = Theme.of(context);
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (bool value) {},
      backgroundColor: Colors.transparent,
      selectedColor: theme.primaryColor.withOpacity(0.1),
      labelStyle: TextStyle(
        color: isSelected
            ? theme.primaryColor
            : theme.textTheme.bodyMedium?.color,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? theme.primaryColor : Colors.grey[300]!,
        ),
      ),
    );
  }
}
