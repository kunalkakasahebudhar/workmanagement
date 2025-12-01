import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:workmnagementadmin/core/theme/app_theme.dart';

class ProductivityScreen extends StatefulWidget {
  const ProductivityScreen({super.key});

  @override
  State<ProductivityScreen> createState() => _ProductivityScreenState();
}

class _ProductivityScreenState extends State<ProductivityScreen> {
  int _selectedView = 0; // 0: Employee, 1: Project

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
                'Productivity & Worklogs',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(
                    value: 0,
                    label: Text('Employee View'),
                    icon: Icon(Icons.person),
                  ),
                  ButtonSegment(
                    value: 1,
                    label: Text('Project View'),
                    icon: Icon(Icons.folder),
                  ),
                ],
                selected: {_selectedView},
                onSelectionChanged: (Set<int> newSelection) {
                  setState(() {
                    _selectedView = newSelection.first;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          if (_selectedView == 0)
            _buildEmployeeView(context)
          else
            _buildProjectView(context),
        ],
      ),
    );
  }

  Widget _buildEmployeeView(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Employee Selector
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Text(
                      'Select Employee:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: 'John Doe',
                        items: ['John Doe', 'Jane Smith', 'Mike Ross']
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (value) {},
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Stats Cards
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Avg Daily Hours',
                    '8.5h',
                    Icons.access_time,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Overtime (Month)',
                    '12h',
                    Icons.trending_up,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Under-time Days',
                    '2',
                    Icons.warning_amber,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    context,
                    'Late Logins',
                    '1',
                    Icons.timer_off,
                    Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Charts
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Work Hours Trend (30 Days)',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            height: 300,
                            child: LineChart(
                              LineChartData(
                                gridData: const FlGridData(show: false),
                                titlesData: const FlTitlesData(show: false),
                                borderData: FlBorderData(show: false),
                                lineBarsData: [
                                  LineChartBarData(
                                    spots: const [
                                      FlSpot(0, 8),
                                      FlSpot(1, 8.5),
                                      FlSpot(2, 7.5),
                                      FlSpot(3, 9),
                                      FlSpot(4, 8),
                                      FlSpot(5, 8.2),
                                      FlSpot(6, 0),
                                    ],
                                    isCurved: true,
                                    color: theme.primaryColor,
                                    barWidth: 3,
                                    dotData: const FlDotData(show: false),
                                    belowBarData: BarAreaData(
                                      show: true,
                                      color: theme.primaryColor.withOpacity(
                                        0.1,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  flex: 1,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Focus vs Break',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            height: 300,
                            child: PieChart(
                              PieChartData(
                                sections: [
                                  PieChartSectionData(
                                    value: 75,
                                    title: 'Focus',
                                    color: AppTheme.lightPrimary,
                                    radius: 50,
                                    titleStyle: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  PieChartSectionData(
                                    value: 25,
                                    title: 'Break',
                                    color: Colors.grey[300],
                                    radius: 50,
                                    titleStyle: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectView(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Time Split by Project',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            height: 300,
                            child: PieChart(
                              PieChartData(
                                sections: [
                                  PieChartSectionData(
                                    value: 40,
                                    title: 'Proj A',
                                    color: Colors.blue,
                                    radius: 60,
                                  ),
                                  PieChartSectionData(
                                    value: 30,
                                    title: 'Proj B',
                                    color: Colors.green,
                                    radius: 60,
                                  ),
                                  PieChartSectionData(
                                    value: 20,
                                    title: 'Proj C',
                                    color: Colors.orange,
                                    radius: 60,
                                  ),
                                  PieChartSectionData(
                                    value: 10,
                                    title: 'Other',
                                    color: Colors.grey,
                                    radius: 60,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Project Details', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 16),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 3,
                      separatorBuilder: (context, index) => const Divider(),
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            'Project ${String.fromCharCode(65 + index)}',
                          ),
                          subtitle: Text('${120 + index * 10} hours logged'),
                          trailing: Chip(
                            label: const Text('Active'),
                            backgroundColor: Colors.green.withOpacity(0.1),
                            labelStyle: const TextStyle(color: Colors.green),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 12),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
