import 'package:flutter/material.dart';

class BuildAuthAppBar extends StatelessWidget implements PreferredSizeWidget {
  final void Function() onPressedBackArrow;

  const BuildAuthAppBar({super.key, required this.onPressedBackArrow});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leadingWidth: 64,
      leading: IconButton(
        onPressed: onPressedBackArrow,
        tooltip: 'Back',
        icon: const Icon(Icons.arrow_back_rounded, size: 26),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
