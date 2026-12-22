import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

/// A big figure with its unit underneath. Long figures shrink to fit.
class BuildStat extends StatelessWidget {
  final String num;
  final String name;
  final TextStyle? numStyle;

  const BuildStat(
      {super.key, required this.num, required this.name, this.numStyle});

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(num, style: numStyle ?? appTextTheme.displaySmall),
          ),
          const SizedBox(height: 4),
          Text(name, style: appTextTheme.bodyMedium),
        ],
      ),
    );
  }
}
