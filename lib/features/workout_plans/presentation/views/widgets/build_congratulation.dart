import 'package:fitness_tracker_app/core/constants/images.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_button.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_photo_message.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/home_main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BuildCongratulation extends StatelessWidget {
  const BuildCongratulation({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return BuildPhotoMessage(
          image: shouldersImage,
          alignment: const Alignment(0.1, 0),
          title: 'Well done!',
          titleStyle: appTextTheme.displayMedium,
          subtitle: 'You made it to the end of the workout.',
          actions: Column(
            children: [
              BuildButton(
                onPressed: () {
                  HomeCubit.get(context).currentIndex = 1;
                  HomeCubit.get(context).getReportData();
                  navigateAndFinish(context, const HomeMainScreen());
                },
                text: 'View report',
                isLoading: false,
              ),
              const SizedBox(height: 12),
              BuildButton(
                onPressed: () {
                  navigateAndFinish(context, const HomeMainScreen());
                },
                text: 'Go to home',
                isPrimary: false,
                isLoading: false,
              ),
            ],
          ),
        );
      },
    );
  }
}
