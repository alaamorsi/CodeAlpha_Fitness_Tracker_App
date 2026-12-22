import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

/// The app button: volt for the main action of a screen, graphite for the rest.
class BuildButton extends StatelessWidget {
  final String text;
  final bool isLoading;
  final bool isPrimary;
  final Widget? leading;
  final void Function()? onPressed;

  const BuildButton({
    super.key,
    required this.isLoading,
    required this.text,
    this.isPrimary = true,
    this.leading,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final Color foreground = isPrimary ? onMainColor : textColor;
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: isPrimary ? mainColor : surfaceHighColor,
        foregroundColor: foreground,
        minimumSize: const Size(double.infinity, 56),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        textStyle: appTextTheme.labelLarge,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(controlRadius),
        ),
      ),
      onPressed: onPressed,
      child: isLoading
          ? SizedBox.square(
              dimension: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: foreground,
                semanticsLabel: 'Loading',
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 12)],
                Flexible(child: Text(text, textAlign: TextAlign.center)),
              ],
            ),
    );
  }
}
