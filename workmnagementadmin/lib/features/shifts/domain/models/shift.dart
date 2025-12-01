import 'package:flutter/material.dart';

class Shift {
  final String id;
  final String name;
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final List<String> applicableTeams;
  final bool isActive;

  const Shift({
    required this.id,
    required this.name,
    required this.startTime,
    required this.endTime,
    required this.applicableTeams,
    this.isActive = true,
  });
}
