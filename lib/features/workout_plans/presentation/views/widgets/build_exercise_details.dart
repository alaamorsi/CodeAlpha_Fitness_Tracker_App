import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/widgets/build_exercise_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BuildExerciseDetails extends StatelessWidget {
  final String image;
  final String name;
  final String times;
  final String instructions;

  const BuildExerciseDetails(
      {super.key,
      required this.image,
      required this.name,
      required this.times,
      required this.instructions});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(screenPadding, 12, screenPadding, 12),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(cardRadius),
          child: SizedBox(
            height: 0.42.sh,
            child: BuildExerciseImage(
                image: image,
                iconSize: 48,
                errorText: 'Animation not available'),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child:
                  Text(exerciseTitle(name), style: appTextTheme.headlineMedium),
            ),
            const SizedBox(width: 16),
            Text(
              times,
              style: appTextTheme.displayMedium!
                  .copyWith(color: mainColor, height: 0.9),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          instructions,
          style: appTextTheme.bodyLarge!.copyWith(color: mutedTextColor),
        ),
      ],
    );
  }
}
