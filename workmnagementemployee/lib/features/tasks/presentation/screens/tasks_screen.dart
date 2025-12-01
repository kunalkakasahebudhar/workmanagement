import 'package:flutter/material.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          color: theme.cardColor,
          child: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'My Tasks'),
              Tab(text: 'Worklog History'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [_buildTaskList(theme), _buildWorklogHistory(theme)],
          ),
        ),
      ],
    );
  }

  Widget _buildTaskList(ThemeData theme) {
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Chip(
                      label: Text(
                        index % 2 == 0 ? 'High Priority' : 'Medium Priority',
                      ),
                      backgroundColor: index % 2 == 0
                          ? Colors.red.withOpacity(0.1)
                          : Colors.orange.withOpacity(0.1),
                      labelStyle: TextStyle(
                        color: index % 2 == 0 ? Colors.red : Colors.orange,
                        fontSize: 12,
                      ),
                    ),
                    Text('Due Today', style: theme.textTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Implement Feature #${index + 1}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Description of the task goes here. It involves multiple steps and requires attention to detail.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('View Details'),
                    ),
                    const SizedBox(width: 12),
                    FilledButton(
                      onPressed: () {},
                      child: const Text('Start Working'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWorklogHistory(ThemeData theme) {
    return ListView.separated(
      padding: const EdgeInsets.all(24),
      itemCount: 10,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: theme.primaryColor.withOpacity(0.1),
            child: Icon(Icons.check, color: theme.primaryColor),
          ),
          title: Text('Completed Task #${10 - index}'),
          subtitle: Text('Project Alpha • 2h 30m'),
          trailing: Text('Yesterday', style: theme.textTheme.bodySmall),
        );
      },
    );
  }
}
