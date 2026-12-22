import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_choice_tile.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_question.dart';
import 'package:flutter/material.dart';

class BuildGoal extends StatefulWidget {
  const BuildGoal({super.key});

  @override
  State<BuildGoal> createState() => _BuildGoalState();
}

class _BuildGoalState extends State<BuildGoal> {
  static const List<(String, IconData)> goals = [
    ('Lose Weight', Icons.sports_gymnastics),
    ('Build Muscle', Icons.fitness_center),
    ('Stay Fit', Icons.directions_run),
  ];

  int? selectedGoal;

  @override
  Widget build(BuildContext context) {
    return BuildQuestion(
      title: 'Set your workout goal',
      subtitle: 'What\'s your primary fitness goal?',
      child: Column(
        children: [
          for (int i = 0; i < goals.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            Expanded(
              child: BuildChoiceTile(
                text: goals[i].$1,
                icon: goals[i].$2,
                isSelected: selectedGoal == i,
                onTap: () {
                  setState(() {
                    selectedGoal = i;
                  });
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
