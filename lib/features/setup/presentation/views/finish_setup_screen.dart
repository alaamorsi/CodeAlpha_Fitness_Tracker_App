import 'package:fitness_tracker_app/core/constants/images.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_button.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_photo_message.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/home_main_screen.dart';
import 'package:flutter/material.dart';

class FinishSetupScreen extends StatelessWidget {
  const FinishSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BuildPhotoMessage(
      image: dailyImage,
      alignment: const Alignment(-0.15, 0),
      title: 'Your workout plan is ready!',
      subtitle:
          'Two plans and six body areas are waiting for you on the home screen.',
      actions: BuildButton(
        onPressed: () {
          navigateAndFinish(context, const HomeMainScreen());
        },
        text: 'Get started',
        isLoading: false,
      ),
    );
  }
}
