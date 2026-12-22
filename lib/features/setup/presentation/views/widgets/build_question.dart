import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

/// One setup step: the question on top, the answer filling what is left.
class BuildQuestion extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const BuildQuestion({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(screenPadding, 20, screenPadding, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: appTextTheme.headlineLarge),
          const SizedBox(height: 8),
          Text(subtitle, style: appTextTheme.bodyMedium),
          const SizedBox(height: 24),
          Expanded(child: child),
        ],
      ),
    );
  }
}
