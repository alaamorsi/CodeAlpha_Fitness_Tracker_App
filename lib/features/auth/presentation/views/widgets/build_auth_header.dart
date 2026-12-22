import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

class BuildAuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const BuildAuthHeader(
      {super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: appTextTheme.headlineLarge),
        const SizedBox(height: 10),
        Text(subtitle, style: appTextTheme.bodyMedium),
      ],
    );
  }
}
