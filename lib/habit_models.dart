import 'package:flutter/material.dart';

class Habit {
  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final int targetDays;
  final List<DateTime> completedDates;

  Habit({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.targetDays,
    List<DateTime>? completedDates,
  }) : completedDates = completedDates ?? [];

  bool isCompletedOn(DateTime date) {
    return completedDates.any((d) =>
        d.year == date.year && d.month == date.month && d.day == date.day);
  }

  void toggleCompletion(DateTime date) {
    if (isCompletedOn(date)) {
      completedDates.removeWhere((d) =>
          d.year == date.year && d.month == date.month && d.day == date.day);
    } else {
      completedDates.add(date);
    }
  }

  double get progress {
    if (targetDays == 0) return 0;
    // For simplicity, progress depends on completed days vs targetDays per week
    // We'll just return a ratio for now
    return (completedDates.length / targetDays).clamp(0.0, 1.0);
  }
}
