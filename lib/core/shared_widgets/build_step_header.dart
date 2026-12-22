import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

/// Progress through a list of steps, with room for a button on the left.
class BuildStepHeader extends StatelessWidget {
  final int step;
  final int total;
  final IconData icon;
  final String tooltip;
  final void Function()? onPressed;

  const BuildStepHeader({
    super.key,
    required this.step,
    required this.total,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (onPressed != null)
          Transform.translate(
            offset: const Offset(-12, 0),
            child: IconButton(
              onPressed: onPressed,
              tooltip: tooltip,
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              icon: Icon(icon, size: 26),
            ),
          )
        else
          const SizedBox(height: 48),
        Expanded(
          child: LinearProgressIndicator(
            value: total == 0 ? 0 : (step / total).clamp(0.0, 1.0),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
            semanticsLabel: 'Progress',
          ),
        ),
        const SizedBox(width: 16),
        Text(
          '$step/$total',
          style: appTextTheme.titleMedium!
              .copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
        ),
      ],
    );
  }
}
