import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/features/setup/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/setup/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_choice_tile.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_question.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BuildGenders extends StatelessWidget {
  const BuildGenders({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => SetupCubit(),
      child: BlocConsumer<SetupCubit, SetupStates>(
        listener: (context, state) {},
        builder: (context, state) {
          SetupCubit genderCubit = SetupCubit.get(context);
          return BuildQuestion(
            title: 'Select your gender',
            subtitle: 'Help us understand you better.',
            child: Column(
              children: [
                Expanded(
                  child: BuildChoiceTile(
                    text: 'Man',
                    icon: Icons.male_rounded,
                    textStyle: appTextTheme.displayMedium,
                    isSelected: genderCubit.isMan,
                    onTap: () {
                      genderCubit.selectGender('man');
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: BuildChoiceTile(
                    text: 'Woman',
                    icon: Icons.female_rounded,
                    textStyle: appTextTheme.displayMedium,
                    isSelected: !genderCubit.isMan,
                    onTap: () {
                      genderCubit.selectGender('woman');
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
