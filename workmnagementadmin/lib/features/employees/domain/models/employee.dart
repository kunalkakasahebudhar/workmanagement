class Employee {
  final String id;
  final String name;
  final String email;
  final String role;
  final String department;
  final String workType; // Remote, Hybrid, Office
  final String status; // Active, Inactive
  final String avatarUrl;

  const Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.department,
    required this.workType,
    required this.status,
    this.avatarUrl = '',
  });
}
