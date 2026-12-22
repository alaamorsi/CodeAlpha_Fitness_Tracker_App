import 'package:fitness_tracker_app/core/constants/images.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_button.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_text_form_field.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_body_areas.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_bottom_nav.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_hero_plan.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_home_item.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_plan_item.dart';
import 'package:fitness_tracker_app/features/report/data/models/report_model.dart';
import 'package:fitness_tracker_app/features/report/presentation/views/widgets/build_chart_card.dart';
import 'package:fitness_tracker_app/features/report/presentation/views/widgets/build_totals.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/finish_setup_screen.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/setup_screen.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_choice_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

/// Shows [child] on a 360x740 phone with text scaled to 1.3. An overflow
/// throws, which fails the test.
Future<void> pumpOnSmallPhone(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(360, 740);
  tester.view.devicePixelRatio = 1.0;
  tester.platformDispatcher.textScaleFactorTestValue = 1.3;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(ScreenUtilInit(
    designSize: const Size(360, 690),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (_, __) => MaterialApp(theme: buildAppTheme(), home: child),
  ));
  await tester.pumpAndSettle();
}

Widget scrollable(List<Widget> children) => Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(screenPadding),
        children: children,
      ),
    );

void main() {
  testWidgets('plan cards show their text and open on tap', (tester) async {
    final List<String> opened = [];
    await pumpOnSmallPhone(
      tester,
      scrollable([
        BuildHeroPlan(
          image: fullBodyImage,
          text1: 'Full-Body HIIT Blast',
          text2: '150 min  ·  Intermediate',
          onTap: () => opened.add('full'),
        ),
        BuildPlanItem(
          image: dailyImage,
          text1: 'Daily Exercise',
          text2: '20 min  ·  Beginner',
          onTap: () => opened.add('daily'),
        ),
      ]),
    );
    await tester.tap(find.byType(BuildHeroPlan));
    await tester.tap(find.byType(BuildPlanItem));
    expect(find.text('Full-Body HIIT Blast'), findsOneWidget);
    expect(opened, ['full', 'daily']);
  });

  testWidgets('each body area reports its own index', (tester) async {
    const titles = ['Chest', 'Shoulders', 'Arms', 'Back', 'Stomach', 'Legs'];
    final List<int> tapped = [];
    await pumpOnSmallPhone(
      tester,
      scrollable([
        BuildBodyAreas(
          images: const [
            chestImage,
            shouldersImage,
            armsImage,
            backImage,
            stomachImage,
            legsImage,
          ],
          titles: titles,
          onTap: tapped.add,
        ),
      ]),
    );
    for (final String title in titles) {
      await tester.ensureVisible(find.text(title));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(BuildHomeItem, title));
    }
    expect(tapped, [0, 1, 2, 3, 4, 5]);
  });

  testWidgets('bottom navigation has large targets and reports taps',
      (tester) async {
    int? selected;
    await pumpOnSmallPhone(
      tester,
      Scaffold(
        bottomNavigationBar: BuildBottomNav(
          selectedIndex: 0,
          onTabChange: (index) => selected = index,
          tabs: const [
            BottomNavTab(icon: Icons.home_rounded, text: 'Home'),
            BottomNavTab(icon: Icons.bar_chart_rounded, text: 'Report'),
            BottomNavTab(icon: Icons.settings_rounded, text: 'Settings'),
          ],
        ),
      ),
    );
    for (final Element target in find.byType(InkWell).evaluate()) {
      expect(target.size!.height, greaterThanOrEqualTo(48));
    }
    await tester.tap(find.text('Report'));
    expect(selected, 1);
  });

  testWidgets('totals are grouped, and missing totals have a message',
      (tester) async {
    await pumpOnSmallPhone(
      tester,
      scrollable([
        BuildTotals(
          report: ReportModel(workouts: 1204, minutes: 131000, kcal: 1860000),
        ),
        const BuildTotals(report: null),
      ]),
    );
    expect(find.text('1,204'), findsOneWidget);
    expect(find.text('1,860,000'), findsOneWidget);
    expect(find.text('No totals to show yet'), findsOneWidget);
  });

  testWidgets('chart says it is sample data and offers every period',
      (tester) async {
    String? chosen;
    await pumpOnSmallPhone(
      tester,
      scrollable([
        BuildChartCard(
          selectedPeriod: 'This Week',
          onSelected: (period) => chosen = period,
        ),
      ]),
    );
    expect(find.textContaining('Sample data'), findsOneWidget);
    await tester.tap(find.text('This Week'));
    await tester.pumpAndSettle();
    expect(find.text('Last Week'), findsOneWidget);
    expect(find.text('This Month'), findsOneWidget);
    await tester.tap(find.text('Last Month'));
    await tester.pumpAndSettle();
    expect(chosen, 'Last Month');
  });

  testWidgets('setup walks through five steps and back', (tester) async {
    await pumpOnSmallPhone(tester, const SetupScreen());
    bool isChosen(String text) => tester
        .widget<BuildChoiceTile>(find.widgetWithText(BuildChoiceTile, text))
        .isSelected;

    expect(isChosen('Man'), isTrue);
    await tester.tap(find.text('Woman'));
    await tester.pumpAndSettle();
    expect(isChosen('Man'), isFalse);
    expect(isChosen('Woman'), isTrue);

    for (final String title in [
      'Enter your age',
      'Enter your height',
      'Enter your weight',
      'Set your workout goal',
    ]) {
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text(title), findsOneWidget);
    }
    expect(find.text('5/5'), findsOneWidget);
    await tester.tap(find.text('Build Muscle'));
    await tester.pumpAndSettle();
    expect(isChosen('Build Muscle'), isTrue);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your weight'), findsOneWidget);
    expect(find.text('4/5'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.byType(FinishSetupScreen), findsOneWidget);
  });

  testWidgets('password field can show and hide its text', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await pumpOnSmallPhone(
      tester,
      scrollable([
        BuildTextFormField(
          controller: controller,
          label: 'Password',
          isPassword: true,
          prefixIcon: Icons.lock_outline,
          suffixIcon: Icons.visibility_off_outlined,
          onValidate: (_) => null,
          suffixOnPressed: () {},
        ),
      ]),
    );
    bool hidden() =>
        tester.widget<EditableText>(find.byType(EditableText)).obscureText;
    expect(hidden(), isTrue);
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(hidden(), isFalse);
  });

  testWidgets('button fires its callback and shows loading', (tester) async {
    int taps = 0;
    await pumpOnSmallPhone(
      tester,
      Scaffold(
        body: BuildButton(
          text: 'Start',
          isLoading: false,
          onPressed: () => taps++,
        ),
      ),
    );
    await tester.tap(find.text('Start'));
    expect(taps, 1);
    await tester.pumpWidget(MaterialApp(
      theme: buildAppTheme(),
      home: const Scaffold(body: BuildButton(text: 'Start', isLoading: true)),
    ));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
