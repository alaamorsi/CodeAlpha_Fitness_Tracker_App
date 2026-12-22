import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/images.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/constants/variables.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/start_screen.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/home_main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(appOverlayStyle);
    controller =
        AnimationController(duration: const Duration(seconds: 5), vsync: this);
    animation = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.0, 0.18, curve: Curves.easeOut),
    );

    controller.forward();

    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        onAnimationEnd();
      }
    });
  }

  void onAnimationEnd() async {
    await AuthenticationCubit.get(context).getUserData();
    if (uId != null && uId != '') {
      if (mounted) {
        navigateAndFinish(context, const HomeMainScreen());
      }
    } else {
      if (mounted) {
        navigateAndFinish(context, const StartScreen());
      }
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: animation,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: FractionallySizedBox(
                heightFactor: 0.7,
                child: Image.asset(
                  splashImage,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  cacheWidth: 1200,
                  excludeFromSemantics: true,
                ),
              ),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.55, 0.9],
                  colors: [Color(0x000E1012), backgroundColor],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    screenPadding, 32, screenPadding, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text('BeFit', style: appTextTheme.displayLarge),
                    ),
                    const Spacer(),
                    AnimatedBuilder(
                      animation: controller,
                      builder: (context, _) => LinearProgressIndicator(
                        value: controller.value,
                        minHeight: 4,
                        borderRadius: BorderRadius.circular(2),
                        semanticsLabel: 'Loading',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
