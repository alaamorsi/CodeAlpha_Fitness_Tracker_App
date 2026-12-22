import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_photo.dart';
import 'package:flutter/material.dart';

/// A full screen that closes a flow: photo, big line, what to do next.
class BuildPhotoMessage extends StatelessWidget {
  final String image;
  final Alignment alignment;
  final String title;
  final String subtitle;
  final TextStyle? titleStyle;
  final Widget actions;

  const BuildPhotoMessage({
    super.key,
    required this.image,
    this.alignment = Alignment.center,
    required this.title,
    required this.subtitle,
    this.titleStyle,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: BuildPhoto(image: image, alignment: alignment, scrim: 1),
            ),
          ),
          SafeArea(
            top: false,
            minimum: const EdgeInsets.only(bottom: 24),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: titleStyle ?? appTextTheme.displaySmall),
                  const SizedBox(height: 12),
                  Text(subtitle, style: appTextTheme.bodyMedium),
                  const SizedBox(height: 32),
                  actions,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
