import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_photo.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_tap_card.dart';
import 'package:flutter/material.dart';

/// The leading plan: a full photo with the title and the go button over it.
class BuildHeroPlan extends StatelessWidget {
  final String image;
  final String text1;
  final String text2;
  final void Function() onTap;

  const BuildHeroPlan({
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
      child: Stack(
        children: [
          Positioned.fill(
            child: BuildPhoto(
              image: image,
              alignment: const Alignment(-0.1, 0),
              scrim: 0.96,
              scrimColor: surfaceColor,
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 320),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 160, 20, 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(text1, style: appTextTheme.headlineLarge),
                        const SizedBox(height: 8),
                        Text(
                          text2,
                          style: appTextTheme.titleSmall!
                              .copyWith(color: const Color(0xffD5DAD6)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  const DecoratedBox(
                    decoration:
                        BoxDecoration(color: mainColor, shape: BoxShape.circle),
                    child: Padding(
                      padding: EdgeInsets.all(14),
                      child: Icon(Icons.arrow_forward_rounded,
                          size: 28, color: onMainColor),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
