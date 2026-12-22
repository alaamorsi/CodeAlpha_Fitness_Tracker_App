import 'package:fitness_tracker_app/core/constants/images.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/login_screen.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/register_screen.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/start_screen.dart';
import 'package:fitness_tracker_app/features/home/data/models/exercise_model.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/home_main_screen.dart';
import 'package:fitness_tracker_app/features/report/data/models/report_model.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/finish_setup_screen.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/setup_screen.dart';
import 'package:fitness_tracker_app/features/splash/presentation/views/splash_screen.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/exercise_details_screen.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/exercise_plan_details_screen.dart';
import 'package:fitness_tracker_app/features/workout_plans/presentation/views/widgets/build_congratulation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

ExerciseModel _exercise(String name) => ExerciseModel(
      bodyPart: 'cardio',
      equipment: 'body weight',
      gifUrl: 'https://example.invalid/a.gif',
      id: name,
      name: name,
      target: 'cardiovascular system',
      secondaryMuscles: [],
      instructions: ['Keep your back straight and your core tight. ' * 4],
    );

HomeCubit _cubit(int tab) => HomeCubit()
  ..currentIndex = tab
  ..userReport = ReportModel(workouts: 24, minutes: 310, kcal: 1860)
  ..exercisesDailyPlanList = [
    _exercise('mountain climber'),
    _exercise('stationary bike run with a very long name version 3'),
  ];

ExercisePlanDetailsScreen _plan(String title) => ExercisePlanDetailsScreen(
      title: title,
      description: 'A quick session. ' * 8,
      numWorkouts: '29',
      numMinutes: '150',
      numKcal: '500',
      image: dailyImage,
    );

/// Lays out every screen on every supported phone size, at normal and large
/// text. An overflow throws, which fails the test. No Firebase is started.
void main() {
  final Map<String, (int, Widget Function())> screens = {
    'home': (0, () => const HomeMainScreen()),
    'report': (1, () => const HomeMainScreen()),
    'settings': (2, () => const HomeMainScreen()),
    'splash': (0, () => const SplashScreen()),
    'start': (0, () => const StartScreen()),
    'login': (0, () => LoginScreen()),
    'register': (0, () => RegisterScreen()),
    'setup': (0, () => const SetupScreen()),
    'finish': (0, () => const FinishSetupScreen()),
    'plan': (0, () => _plan('Daily Exercise')),
    'plan without exercises': (0, () => _plan('Full-Body HIIT Blast')),
    'exercise': (
      0,
      () => const ExerciseDetailsScreen(
          type: 'Daily Exercise', workouts: 5, minutes: 20, kcal: 50)
    ),
    'congratulation': (0, () => const BuildCongratulation()),
  };

  for (final Size size in const [
    Size(360, 740),
    Size(390, 844),
    Size(412, 915)
  ]) {
    for (final double textScale in const [1.0, 1.3]) {
      for (final MapEntry(:key, :value) in screens.entries) {
        testWidgets('$key fits ${size.width}x${size.height} at $textScale',
            (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          tester.platformDispatcher.textScaleFactorTestValue = textScale;
          addTearDown(tester.view.reset);
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          final (int tab, Widget Function() build) = value;
          await tester.pumpWidget(ScreenUtilInit(
            designSize: const Size(360, 690),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (_, __) => MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => _cubit(tab)),
                BlocProvider(create: (_) => AuthenticationCubit()),
              ],
              child: MaterialApp(theme: buildAppTheme(), home: build()),
            ),
          ));
          await tester.pump(const Duration(seconds: 1));
          expect(tester.takeException(), isNull);

          final Finder page = find.byType(Scrollable);
          if (page.evaluate().isNotEmpty) {
            await tester.drag(page.first, const Offset(0, -500));
            await tester.pump(const Duration(seconds: 1));
            expect(tester.takeException(), isNull);
          }
        });
      }
    }
  }
}
