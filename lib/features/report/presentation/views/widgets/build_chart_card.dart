import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/features/report/presentation/views/widgets/build_chart_analysis.dart';
import 'package:flutter/material.dart';

class BuildChartCard extends StatelessWidget {
  final String selectedPeriod;
  final void Function(String period) onSelected;

  const BuildChartCard(
      {super.key, required this.selectedPeriod, required this.onSelected});

  static const List<String> periods = [
    'This Week',
    'Last Week',
    'This Month',
    'Last Month',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(cardRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Statistics', style: appTextTheme.titleLarge),
              ),
              const SizedBox(width: 8),
              _buildPeriodMenu(),
            ],
          ),
          Text(
            'Sample data, not your own activity yet.',
            style: appTextTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          const Wrap(
            spacing: 18,
            runSpacing: 8,
            children: [
              _LegendItem(color: mainColor, text: 'Workouts'),
              _LegendItem(color: chartMinutesColor, text: 'Minutes'),
              _LegendItem(color: chartKcalColor, text: 'Kcal'),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 232,
            child: CustomBarChart(type: selectedPeriod.toLowerCase()),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodMenu() {
    return PopupMenuButton<String>(
      position: PopupMenuPosition.under,
      tooltip: 'Choose a period',
      initialValue: selectedPeriod,
      onSelected: onSelected,
      borderRadius: BorderRadius.circular(controlRadius),
      itemBuilder: (BuildContext context) => [
        for (final String period in periods)
          PopupMenuItem<String>(value: period, child: Text(period)),
      ],
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.only(left: 14, right: 8),
        decoration: BoxDecoration(
          color: surfaceHighColor,
          borderRadius: BorderRadius.circular(controlRadius),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(selectedPeriod, style: appTextTheme.titleSmall),
            const SizedBox(width: 2),
            const Icon(Icons.expand_more_rounded,
                size: 22, color: mutedTextColor),
          ],
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;

  const _LegendItem({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 7),
        Text(text, style: appTextTheme.labelMedium),
      ],
    );
  }
}
