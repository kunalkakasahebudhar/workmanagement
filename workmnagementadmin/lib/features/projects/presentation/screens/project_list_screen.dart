import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:workmnagementadmin/core/theme/app_theme.dart';
import 'package:workmnagementadmin/features/projects/domain/models/project.dart';

class ProjectListScreen extends StatefulWidget {
  const ProjectListScreen({super.key});

  @override
  State<ProjectListScreen> createState() => _ProjectListScreenState();
}

class _ProjectListScreenState extends State<ProjectListScreen> {
  final List<Project> _projects = List.generate(
    10,
    (index) => Project(
      id: 'PROJ-$index',
      name: 'Project ${String.fromCharCode(65 + index)}',
      client: 'Client ${String.fromCharCode(88 + index)}',
      manager: 'Manager Name',
      deadline: DateTime.now().add(Duration(days: index * 10)),
      status: index % 3 == 0
          ? 'Completed'
          : (index % 2 == 0 ? 'Active' : 'On-hold'),
      totalHours: 100 + index * 20,
    ),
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
                'Projects & Tasks',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('Create Project'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Filters
          Wrap(
            spacing: 12,
            children: [
              _buildFilterChip(context, 'All', true),
              _buildFilterChip(context, 'Active', false),
              _buildFilterChip(context, 'Completed', false),
              _buildFilterChip(context, 'On-hold', false),
            ],
          ),
          const SizedBox(height: 24),

          // Project Grid
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 400,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.5,
              ),
              itemCount: _projects.length,
              itemBuilder: (context, index) {
                final project = _projects[index];
                Color statusColor;
                switch (project.status) {
                  case 'Active':
                    statusColor = AppTheme.lightPrimary;
                    break;
                  case 'Completed':
                    statusColor = AppTheme.lightSuccess;
                    break;
                  case 'On-hold':
                    statusColor = AppTheme.lightWarning;
                    break;
                  default:
                    statusColor = Colors.grey;
                }

                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      context.go('/projects/${project.id}');
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: statusColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  project.status,
                                  style: TextStyle(
                                    color: statusColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Icon(Icons.more_vert, color: Colors.grey[600]),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            project.name,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            project.client,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                          ),
                          const Spacer(),
                          const LinearProgressIndicator(value: 0.7),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Deadline: ${project.deadline.toString().split(' ')[0]}',
                                style: theme.textTheme.bodySmall,
                              ),
                              Text(
                                '${project.totalHours}h logged',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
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
