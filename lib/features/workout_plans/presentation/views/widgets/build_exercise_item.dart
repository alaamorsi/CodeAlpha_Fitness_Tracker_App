import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/widgets/build_exercise_image.dart';
import 'package:flutter/material.dart';

class BuildExerciseItem extends StatelessWidget {
  final String image;
  final String name;
  final String times;

  const BuildExerciseItem(
      {super.key,
      required this.image,
      required this.name,
      required this.times});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(controlRadius),
            child: SizedBox.square(
              dimension: 64,
              child: BuildExerciseImage(image: image, iconSize: 24),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(exerciseTitle(name), style: appTextTheme.titleMedium),
          ),
          const SizedBox(width: 12),
          Text(times, style: appTextTheme.headlineSmall),
        ],
      ),
    );
  }
}
