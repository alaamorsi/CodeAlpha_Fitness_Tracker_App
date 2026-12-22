import 'dart:ui';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_photo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// The plan photo with its title. Folds into a plain bar on scroll.
class BuildPlanAppBar extends StatelessWidget {
  final String image;
  final String title;
  final void Function() onPressed;

  const BuildPlanAppBar({
    super.key,
    required this.image,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      automaticallyImplyLeading: false,
      expandedHeight: 280.0.h,
      leadingWidth: 72,
      leading: Center(
        child: IconButton(
          onPressed: onPressed,
          tooltip: 'Back',
          style: IconButton.styleFrom(
            backgroundColor: const Color(0xB30E1012),
            minimumSize: const Size(48, 48),
          ),
          icon: const Icon(Icons.arrow_back_rounded, size: 26),
        ),
      ),
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          // Open, the title lines up with the text below. Folded, it clears
          // the back button.
          final double folded =
              kToolbarHeight + MediaQuery.paddingOf(context).top;
          final double open =
              ((constraints.maxHeight - folded) / (280.0.h - kToolbarHeight))
                  .clamp(0.0, 1.0);
          return FlexibleSpaceBar(
            collapseMode: CollapseMode.pin,
            expandedTitleScale: 1.7,
            titlePadding: EdgeInsets.only(
              left: lerpDouble(72, screenPadding, open)!,
              bottom: 14,
              right: screenPadding,
            ),
            title: Text(title, style: appTextTheme.titleLarge),
            background: BuildPhoto(
              image: image,
              alignment: const Alignment(0, -0.4),
              scrim: 1,
            ),
          );
        },
      ),
    );
  }
}
