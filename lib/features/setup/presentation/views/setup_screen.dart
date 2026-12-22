import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_button.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_step_header.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/home_main_screen.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_age.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_genders.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_goal.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_height.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_weight.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/finish_setup_screen.dart';
import 'package:flutter/material.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  late PageController pageController;
  int pageNumber = 1;
  List<Widget> widgetsList = [
    const BuildGenders(),
    const BuildAge(),
    const BuildHeight(),
    const BuildWeight(),
    const BuildGoal()
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    pageController.dispose();
    super.dispose();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.only(top: 12, bottom: 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: screenPadding),
              child: BuildStepHeader(
                step: pageNumber,
                total: widgetsList.length,
                icon: Icons.arrow_back_rounded,
                tooltip: 'Back',
                onPressed:
                    pageNumber > 1 ? () => _goToPage(pageNumber - 2) : null,
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: widgetsList.length,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (int index) {
                  setState(() {
                    pageNumber = index + 1;
                  });
                },
                itemBuilder: (context, index) => widgetsList[index],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: screenPadding),
              child: Row(
                children: [
                  Expanded(
                    child: BuildButton(
                      onPressed: () {
                        navigateAndFinish(context, const HomeMainScreen());
                      },
                      text: 'Skip',
                      isPrimary: false,
                      isLoading: false,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: BuildButton(
                      onPressed: () {
                        if (pageNumber < widgetsList.length) {
                          _goToPage(pageNumber);
                        } else {
                          navigateAndFinish(context, const FinishSetupScreen());
                        }
                      },
                      text: 'Continue',
                      isLoading: false,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
