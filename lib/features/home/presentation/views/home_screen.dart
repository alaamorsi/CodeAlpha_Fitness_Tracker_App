import 'package:fitness_tracker_app/core/constants/images.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_body_areas.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_hero_plan.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_plan_item.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/exercise_plan_details_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeCubit homeCubit = HomeCubit.get(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(screenPadding, 4, screenPadding, 28),
      children: [
        Text('Workout plans for you', style: appTextTheme.titleLarge),
        const SizedBox(height: 14),
        BuildHeroPlan(
          image: fullBodyImage,
          text1: 'Full-Body HIIT Blast',
          text2: '150 min  ·  Intermediate',
          onTap: () => _openFullBodyPlan(context),
        ),
        const SizedBox(height: 12),
        BuildPlanItem(
          image: dailyImage,
          text1: 'Daily Exercise',
          text2: '20 min  ·  Beginner',
          onTap: () => _openDailyPlan(context),
        ),
        const SizedBox(height: 32),
        Text('Body focus area', style: appTextTheme.titleLarge),
        const SizedBox(height: 14),
        BuildBodyAreas(
          images: homeCubit.homeItemImageList,
          titles: homeCubit.homeItemTitleList,
          onTap: (int index) => _openBodyArea(context, index),
        ),
      ],
    );
  }

  void _openFullBodyPlan(BuildContext context) {
    HomeCubit.get(context).getExerciseFullBodyPlan(30);
    navigateTo(
      context,
      ExercisePlanDetailsScreen(
        title: 'Full-Body HIIT Blast',
        description:
            'Get ready for an intense full body workout that will boost your metabolism and torch calories. This high intensity interval training (HIIT) program is designed to increase strength and endurance.',
        numWorkouts: '29',
        numMinutes: '150',
        numKcal: '500',
        image: fullBodyImage,
      ),
    );
  }

  void _openDailyPlan(BuildContext context) {
    HomeCubit.get(context).getExerciseDailyPlan(5);
    navigateTo(
      context,
      ExercisePlanDetailsScreen(
        title: 'Daily Exercise',
        description:
            'Power up your day with a dynamic full-body workout to build strength and stamina. This quick, intense session combines cardio and resistance moves to boost energy, burn calories, and tone muscles efficiently.',
        numWorkouts: '5',
        numMinutes: '20',
        numKcal: '50',
        image: dailyImage,
      ),
    );
  }

  void _openBodyArea(BuildContext context, int index) {
    final HomeCubit homeCubit = HomeCubit.get(context);
    homeCubit.getExerciseByName(homeCubit.getDataTitleList[index], 15);
    navigateTo(
      context,
      ExercisePlanDetailsScreen(
        title: homeCubit.homeItemTitleList[index],
        description: homeCubit.homeItemDescriptionList[index],
        numWorkouts: '15',
        numMinutes: '90',
        numKcal: '230',
        image: homeCubit.homeItemImageList[index],
      ),
    );
  }
}
