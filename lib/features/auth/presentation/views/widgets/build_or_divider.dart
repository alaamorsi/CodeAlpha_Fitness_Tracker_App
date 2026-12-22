import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

class BuildOrDivider extends StatelessWidget {
  const BuildOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: lineColor)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text('or', style: appTextTheme.bodyMedium),
        ),
        const Expanded(child: Divider(color: lineColor)),
      ],
    );
  }
}
