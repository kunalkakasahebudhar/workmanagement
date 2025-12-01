import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(onPressed: () {}, child: const Text('Mark all as read')),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 10,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final isUnread = index < 3;
          return ListTile(
            tileColor: isUnread ? theme.primaryColor.withOpacity(0.05) : null,
            leading: CircleAvatar(
              backgroundColor: isUnread
                  ? theme.primaryColor
                  : Colors.grey.withOpacity(0.2),
              child: Icon(
                Icons.notifications,
                color: isUnread ? Colors.white : Colors.grey,
                size: 20,
              ),
            ),
            title: Text(
              'Notification Title #$index',
              style: TextStyle(
                fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                const Text(
                  'This is a description of the notification. It can be two lines long.',
                ),
                const SizedBox(height: 4),
                Text(
                  '2 hours ago',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            onTap: () {},
          );
        },
      ),
    );
  }
}
