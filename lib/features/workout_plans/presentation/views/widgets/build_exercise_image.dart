import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

/// The remote animation of an exercise, with a quiet stand-in while it loads
/// or when it cannot be fetched.
class BuildExerciseImage extends StatelessWidget {
  final String image;
  final double iconSize;

  /// Shown under the icon when the animation cannot be loaded.
  final String? errorText;

  const BuildExerciseImage(
      {super.key, required this.image, required this.iconSize, this.errorText});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      image,
      fit: BoxFit.cover,
      excludeFromSemantics: true,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : _standIn(null),
      errorBuilder: (context, error, stackTrace) => _standIn(errorText),
    );
  }

  Widget _standIn(String? text) {
    return ColoredBox(
      color: surfaceColor,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.fitness_center_rounded,
                size: iconSize, color: mutedTextColor),
            if (text != null) ...[
              const SizedBox(height: 12),
              Text(text, style: appTextTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}

/// The API sends names in lower case.
String exerciseTitle(String name) =>
    name.isEmpty ? name : name[0].toUpperCase() + name.substring(1);
