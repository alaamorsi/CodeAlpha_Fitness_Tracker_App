import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/report/data/models/report_model.dart';
import 'package:fitness_tracker_app/features/report/presentation/views/widgets/build_chart_card.dart';
import 'package:fitness_tracker_app/features/report/presentation/views/widgets/build_totals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  String selectedPeriod = "This Week";

  // The cubit only fills userReport once a report document has been read. A new
  // account has none, and reading the late field then throws.
  ReportModel? _loadedReport(HomeCubit homeCubit) {
    try {
      return homeCubit.userReport;
    } on Error {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is HomeGetReportLoadingState) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView(
          padding:
              const EdgeInsets.fromLTRB(screenPadding, 4, screenPadding, 28),
          children: [
            BuildTotals(report: _loadedReport(HomeCubit.get(context))),
            const SizedBox(height: 28),
            BuildChartCard(
              selectedPeriod: selectedPeriod,
              onSelected: (String newValue) {
                setState(() {
                  selectedPeriod = newValue;
                });
              },
            ),
          ],
        );
      },
    );
  }
}
