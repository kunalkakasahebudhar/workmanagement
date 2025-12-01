class Project {
  final String id;
  final String name;
  final String client;
  final String manager;
  final DateTime deadline;
  final String status; // Active, Completed, On-hold
  final int totalHours;

  const Project({
    required this.id,
    required this.name,
    required this.client,
    required this.manager,
    required this.deadline,
    required this.status,
    required this.totalHours,
  });
}

class Task {
  final String id;
  final String title;
  final String priority; // Low, Medium, High
  final List<String> assignees;
  final String status; // Todo, In-progress, Done
  final double estimatedHours;
  final double actualHours;

  const Task({
    required this.id,
    required this.title,
    required this.priority,
    required this.assignees,
    required this.status,
    required this.estimatedHours,
    required this.actualHours,
  });
}
