import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

class BuildTextButton extends StatelessWidget {
  final String text;
  final void Function()? onPressedText;

  const BuildTextButton(
      {super.key, required this.text, required this.onPressedText});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: textColor,
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        textStyle: appTextTheme.titleSmall!.copyWith(
          fontWeight: FontWeight.w700,
          decoration: TextDecoration.underline,
          decorationColor: mutedTextColor,
        ),
      ),
      onPressed: onPressedText,
      child: Text(text),
    );
  }
}
