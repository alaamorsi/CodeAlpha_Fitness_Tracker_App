import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Grouped bars per day. The values are samples, not the user's activity.
class CustomBarChart extends StatelessWidget {
  final String type;
  final DateTime now = DateTime.now();

  CustomBarChart({super.key, required this.type});

  // One entry per day, from the first bar group to the last.
  static const Map<String, List<double>> _thisWeek = {
    'Workouts': [5, 10, 15, 5, 10, 15, 5],
    'Minutes': [15, 5, 10, 10, 15, 5, 15],
    'Kcal': [10, 15, 5, 15, 5, 10, 10],
  };
  static const Map<String, List<double>> _otherPeriods = {
    'Workouts': [5, 5, 10, 5, 15, 10, 15],
    'Minutes': [12, 10, 5, 15, 10, 15, 5],
    'Kcal': [7, 15, 15, 10, 5, 5, 10],
  };
  static const List<Color> _colors = [
    mainColor,
    chartMinutesColor,
    chartKcalColor,
  ];

  Map<String, List<double>> get _values =>
      type == 'this week' ? _thisWeek : _otherPeriods;

  bool get _isWeek => type.endsWith('week');

  @override
  Widget build(BuildContext context) {
    final double labelSpace = MediaQuery.textScalerOf(context).scale(16);
    return Semantics(
      label: 'Bar chart with sample workouts, minutes and kcal',
      child: BarChart(
        swapAnimationDuration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 250),
        BarChartData(
          maxY: 16,
          alignment: BarChartAlignment.spaceBetween,
          barTouchData: _touchData,
          titlesData: _titles(labelSpace),
          borderData: FlBorderData(show: false),
          barGroups: _barGroups,
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: 5,
            getDrawingHorizontalLine: (value) =>
                const FlLine(color: lineColor, strokeWidth: 1),
          ),
        ),
      ),
    );
  }

  List<BarChartGroupData> get _barGroups => [
        for (int day = 0; day < 7; day++)
          BarChartGroupData(
            x: day,
            barsSpace: 2,
            barRods: [
              for (int i = 0; i < _colors.length; i++)
                BarChartRodData(
                  toY: _values.values.elementAt(i)[day],
                  color: _colors[i],
                  width: 7,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(3)),
                ),
            ],
          ),
      ];

  BarTouchData get _touchData => BarTouchData(
        touchTooltipData: BarTouchTooltipData(
          getTooltipColor: (_) => surfaceHighColor,
          tooltipBorder: const BorderSide(color: lineColor),
          tooltipRoundedRadius: 10,
          tooltipPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          fitInsideHorizontally: true,
          fitInsideVertically: true,
          getTooltipItem: (group, groupIndex, rod, rodIndex) => BarTooltipItem(
            '${_values.keys.elementAt(rodIndex)}: ${rod.toY.toInt()}',
            appTextTheme.titleSmall!,
          ),
        ),
      );

  FlTitlesData _titles(double labelSpace) => FlTitlesData(
        topTitles: const AxisTitles(),
        rightTitles: const AxisTitles(),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 5,
            reservedSize: labelSpace + 12,
            getTitlesWidget: (value, meta) => SideTitleWidget(
              axisSide: meta.axisSide,
              space: 10,
              child: Text(
                // The top edge of the scale also asks for a label.
                value % 5 == 0 ? '${value.toInt()}' : '',
                style: appTextTheme.bodySmall,
              ),
            ),
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: labelSpace * 2 + 16,
            getTitlesWidget: _dayTitle,
          ),
        ),
      );

  // Weeks name each day; months name the month once, under the middle group.
  Widget _dayTitle(double value, TitleMeta meta) {
    final int index = value.toInt();
    if (!_isWeek) {
      final int month = type == 'this month' ? now.month : now.month - 1;
      return SideTitleWidget(
        axisSide: meta.axisSide,
        space: 12,
        child: Text(
          index == 3 ? DateFormat.MMMM().format(DateTime(now.year, month)) : '',
          style: appTextTheme.labelMedium,
        ),
      );
    }
    final int offset = type == 'this week' ? index : index - 7;
    final DateTime day = DateTime(now.year, now.month, now.day + offset);
    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 10,
      child: Text.rich(
        TextSpan(
          text: '${DateFormat.E().format(day)}\n',
          style: appTextTheme.bodySmall,
          children: [
            TextSpan(text: '${day.day}', style: appTextTheme.labelMedium),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
