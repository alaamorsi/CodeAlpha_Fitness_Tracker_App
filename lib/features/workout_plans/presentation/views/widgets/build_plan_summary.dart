import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_stat.dart';
import 'package:flutter/material.dart';

/// What the plan is and what it adds up to.
class BuildPlanSummary extends StatelessWidget {
  final String description;
  final String numWorkouts;
  final String numMinutes;
  final String numKcal;

  const BuildPlanSummary({
    super.key,
    required this.description,
    required this.numWorkouts,
    required this.numMinutes,
    required this.numKcal,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(screenPadding, 20, screenPadding, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: BuildStat(num: numWorkouts, name: 'workouts')),
              const SizedBox(width: 12),
              Expanded(child: BuildStat(num: numMinutes, name: 'minutes')),
              const SizedBox(width: 12),
              Expanded(child: BuildStat(num: numKcal, name: 'kcal')),
            ],
          ),
          const SizedBox(height: 20),
          Text(description, style: appTextTheme.bodyMedium),
          const SizedBox(height: 28),
          Text('Exercises', style: appTextTheme.titleLarge),
        ],
      ),
    );
  }
}
