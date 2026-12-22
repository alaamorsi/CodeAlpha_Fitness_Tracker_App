import 'dart:math';
import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_button.dart';
import 'package:fitness_tracker_app/features/home/data/models/exercise_model.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/home_main_screen.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/exercise_details_screen.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/widgets/build_exercise_item.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/widgets/build_plan_app_bar.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/widgets/build_plan_summary.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExercisePlanDetailsScreen extends StatelessWidget {
  final String title;
  final String description;
  final String numWorkouts;
  final String numMinutes;
  final String numKcal;
  final String image;
  final List<int> options = [5, 10, 15, 20];

  // Picked once per exercise, so the list holds still when it rebuilds.
  final Map<int, int> reps = {};

  ExercisePlanDetailsScreen(
      {super.key,
      required this.title,
      required this.description,
      required this.numWorkouts,
      required this.numMinutes,
      required this.numKcal,
      required this.image});

  List<ExerciseModel> _exercises(HomeCubit homeCubit) {
    switch (title) {
      case 'Full-Body HIIT Blast':
        return homeCubit.exercisesFullBodyPlanList;
      case 'Daily Exercise':
        return homeCubit.exercisesDailyPlanList;
      default:
        return homeCubit.exerciseList;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          body: CustomScrollView(
            slivers: [
              BuildPlanAppBar(
                image: image,
                title: title,
                onPressed: () {
                  navigateAndFinish(context, const HomeMainScreen());
                },
              ),
              SliverToBoxAdapter(
                child: BuildPlanSummary(
                  description: description,
                  numWorkouts: numWorkouts,
                  numMinutes: numMinutes,
                  numKcal: numKcal,
                ),
              ),
              if (state is HomeGetDataLoadingState)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                )
              else
                _buildExercises(_exercises(HomeCubit.get(context))),
            ],
          ),
          bottomNavigationBar: DecoratedBox(
            decoration: const BoxDecoration(
              color: backgroundColor,
              border: Border(top: BorderSide(color: lineColor)),
            ),
            child: SafeArea(
              top: false,
              minimum: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    screenPadding, 12, screenPadding, 0),
                child: BuildButton(
                  onPressed: () {
                    navigateTo(
                        context,
                        ExerciseDetailsScreen(
                          type: title,
                          workouts: int.parse(numWorkouts),
                          minutes: int.parse(numMinutes),
                          kcal: int.parse(numKcal),
                        ));
                  },
                  text: 'Start',
                  isLoading: false,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildExercises(List<ExerciseModel> exercises) {
    if (exercises.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(screenPadding),
          child: Text(
            'The exercises could not be loaded. Go back and open this plan again to retry.',
            style: appTextTheme.bodyMedium,
          ),
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(screenPadding, 0, screenPadding, 20),
      sliver: SliverList.separated(
        itemCount: exercises.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, thickness: 1, color: lineColor),
        itemBuilder: (context, index) => BuildExerciseItem(
          image: exercises[index].gifUrl,
          name: exercises[index].name,
          times:
              '×${reps.putIfAbsent(index, () => options[Random().nextInt(options.length)])}',
        ),
      ),
    );
  }
}
