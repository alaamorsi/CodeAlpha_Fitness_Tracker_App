import 'dart:math';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_button.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_step_header.dart';
import 'package:fitness_tracker_app/features/home/data/models/exercise_model.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/widgets/build_congratulation.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/widgets/build_exercise_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExerciseDetailsScreen extends StatefulWidget {
  final String type;
  final int workouts;
  final int minutes;
  final int kcal;

  const ExerciseDetailsScreen(
      {super.key,
      required this.type,
      required this.workouts,
      required this.minutes,
      required this.kcal});

  @override
  State<ExerciseDetailsScreen> createState() => _ExerciseDetailsScreenState();
}

class _ExerciseDetailsScreenState extends State<ExerciseDetailsScreen> {
  late PageController pageController;
  int pageNumber = 1;
  final List<int> options = [5, 10, 15, 20];

  // Picked once per exercise, so the figure holds still while pages turn.
  final Map<int, int> reps = {};

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  List<ExerciseModel> _exercises(HomeCubit homeCubit) {
    switch (widget.type) {
      case 'Full-Body HIIT Blast':
        return homeCubit.exercisesFullBodyPlanList;
      case 'Daily Exercise':
        return homeCubit.exercisesDailyPlanList;
      default:
        return homeCubit.exerciseList;
    }
  }

  void _goToPage(int index) {
    if (MediaQuery.disableAnimationsOf(context)) {
      pageController.jumpToPage(index);
      return;
    }
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _onContinue(int total) async {
    if (pageNumber < total) {
      _goToPage(pageNumber);
      return;
    }
    await HomeCubit.get(context)
        .updateReportData(widget.workouts, widget.minutes, widget.kcal);
    if (mounted) {
      navigateAndFinish(context, const BuildCongratulation());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {},
      builder: (context, state) {
        final List<ExerciseModel> exercises =
            _exercises(HomeCubit.get(context));
        final int total = exercises.length;
        return Scaffold(
          body: SafeArea(
            minimum: const EdgeInsets.only(top: 12, bottom: 20),
            child: state is HomeGetDataLoadingState
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: screenPadding),
                        child: BuildStepHeader(
                          step: pageNumber,
                          total: total,
                          icon: Icons.close_rounded,
                          tooltip: 'Close',
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      Expanded(
                        child: PageView.builder(
                          controller: pageController,
                          itemCount: total,
                          physics: const NeverScrollableScrollPhysics(),
                          onPageChanged: (int index) {
                            setState(() {
                              pageNumber = index + 1;
                            });
                          },
                          itemBuilder: (context, index) => BuildExerciseDetails(
                            image: exercises[index].gifUrl,
                            name: exercises[index].name,
                            times:
                                '×${reps.putIfAbsent(index, () => options[Random().nextInt(options.length)])}',
                            instructions: exercises[index].instructions[0],
                          ),
                        ),
                      ),
                      _buildActions(total),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _buildActions(int total) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(screenPadding, 12, screenPadding, 0),
      child: Row(
        children: [
          if (pageNumber > 1) ...[
            Expanded(
              child: BuildButton(
                onPressed: () => _goToPage(pageNumber - 2),
                text: 'Previous',
                isPrimary: false,
                isLoading: false,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            flex: 2,
            child: BuildButton(
              onPressed: () => _onContinue(total),
              text: pageNumber == total ? 'Done' : 'Continue',
              isLoading: false,
            ),
          ),
        ],
      ),
    );
  }
}
