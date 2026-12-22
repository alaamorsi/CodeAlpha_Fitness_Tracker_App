import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_photo.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_tap_card.dart';
import 'package:flutter/material.dart';

/// A secondary plan: words on graphite, photo on the right.
class BuildPlanItem extends StatelessWidget {
  final String image;
  final String text1;
  final String text2;
  final void Function() onTap;

  const BuildPlanItem({
    super.key,
    required this.image,
    required this.text1,
    required this.text2,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BuildTapCard(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 120),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 11,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(text1, style: appTextTheme.headlineSmall),
                      const SizedBox(height: 6),
                      Text(text2, style: appTextTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 9,
                child: BuildPhoto(
                  image: image,
                  alignment: const Alignment(-0.2, 0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
