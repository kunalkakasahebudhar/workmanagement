import 'package:flutter/material.dart';

class AttendanceRecord {
  final String id;
  final String employeeName;
  final String employeeId;
  final DateTime date;
  final TimeOfDay? clockIn;
  final TimeOfDay? clockOut;
  final Duration breakTime;
  final String status; // Present, Late, Half-day, Absent

  const AttendanceRecord({
    required this.id,
    required this.employeeName,
    required this.employeeId,
    required this.date,
    this.clockIn,
    this.clockOut,
    this.breakTime = Duration.zero,
    required this.status,
  });

  Duration get totalHours {
    if (clockIn == null || clockOut == null) return Duration.zero;
    final start = DateTime(2024, 1, 1, clockIn!.hour, clockIn!.minute);
    final end = DateTime(2024, 1, 1, clockOut!.hour, clockOut!.minute);
    return end.difference(start) - breakTime;
  }
}
