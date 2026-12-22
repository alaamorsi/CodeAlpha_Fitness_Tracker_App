import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/images.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

class BuildHomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const BuildHomeAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: false,
      toolbarHeight: 64.0,
      titleSpacing: screenPadding,
      title: Text(title, style: appTextTheme.headlineMedium),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: screenPadding),
          child: Image.asset(
            appBarIcon,
            width: 28,
            height: 28,
            cacheWidth: 112,
            color: textColor,
            excludeFromSemantics: true,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64.0);
}
