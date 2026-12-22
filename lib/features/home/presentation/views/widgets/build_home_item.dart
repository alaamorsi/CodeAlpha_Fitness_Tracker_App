import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_photo.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_tap_card.dart';
import 'package:flutter/material.dart';

/// One body area. Fills the slot the mosaic gives it.
class BuildHomeItem extends StatelessWidget {
  final String image;
  final String text;
  final Alignment alignment;
  final double zoom;
  final void Function() onTap;

  const BuildHomeItem({
    super.key,
    required this.image,
    required this.text,
    this.alignment = Alignment.center,
    this.zoom = 1.0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BuildTapCard(
      onTap: onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          BuildPhoto(
              image: image,
              alignment: alignment,
              zoom: zoom,
              scrim: 0.9,
              scrimColor: surfaceColor),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(text, style: appTextTheme.titleLarge),
            ),
          ),
        ],
      ),
    );
  }
}
