import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_stat.dart';
import 'package:fitness_tracker_app/features/report/data/models/report_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// The running totals: workouts first and largest, then minutes and kcal.
class BuildTotals extends StatelessWidget {
  final ReportModel? report;

  const BuildTotals({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final ReportModel? totals = report;
    if (totals == null) {
      return Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('No totals to show yet', style: appTextTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'Finish a workout and your workouts, minutes and calories add up here.',
              style: appTextTheme.bodyMedium,
            ),
          ],
        ),
      );
    }
    final NumberFormat format = NumberFormat.decimalPattern('en');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BuildStat(
          num: format.format(totals.workouts),
          name: 'workouts in total',
          numStyle: appTextTheme.displayLarge!.copyWith(color: mainColor),
        ),
        const SizedBox(height: 20),
        const Divider(height: 1, thickness: 1, color: lineColor),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: BuildStat(
                  num: format.format(totals.minutes), name: 'minutes'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: BuildStat(num: format.format(totals.kcal), name: 'kcal'),
            ),
          ],
        ),
      ],
    );
  }
}
