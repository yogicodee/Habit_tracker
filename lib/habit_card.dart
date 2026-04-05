import 'package:flutter/material.dart';
import 'habit_models.dart';
import 'theme.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  final DateTime selectedDate;
  final VoidCallback onToggle;

  const HabitCard({
    Key? key,
    required this.habit,
    required this.selectedDate,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDone = habit.isCompletedOn(selectedDate);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: habit.color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: habit.color.withOpacity(isDone ? 0.0 : 0.3),
          width: 2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              children: [
                // Icon Container
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: HabitTheme.cardLight,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: habit.color.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Icon(
                    habit.icon,
                    size: 28,
                    color: habit.color,
                  ),
                ),
                const SizedBox(width: 16),
                
                // Habit Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        habit.title,
                        style: Theme.of(context).textTheme.displayMedium!.copyWith(
                              fontSize: 18,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${habit.completedDates.length} / ${habit.targetDays} days',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: isDone ? habit.color : HabitTheme.textLight,
                              fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
                            ),
                      ),
                    ],
                  ),
                ),

                // Check button (Animated)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutBack,
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isDone ? habit.color : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDone ? habit.color : HabitTheme.textLight.withOpacity(0.5),
                      width: 2,
                    ),
                    boxShadow: isDone
                        ? [
                            BoxShadow(
                              color: habit.color.withOpacity(0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            )
                          ]
                        : null,
                  ),
                  child: isDone
                      ? const Icon(Icons.check, color: Colors.white, size: 20)
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
