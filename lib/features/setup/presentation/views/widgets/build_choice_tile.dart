import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

/// One answer in a single-choice question. The chosen one turns volt.
class BuildChoiceTile extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool isSelected;
  final TextStyle? textStyle;
  final void Function() onTap;

  const BuildChoiceTile({
    super.key,
    required this.text,
    required this.icon,
    required this.isSelected,
    this.textStyle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color foreground = isSelected ? onMainColor : textColor;
    return MergeSemantics(
      child: Semantics(
        inMutuallyExclusiveGroup: true,
        checked: isSelected,
        child: Material(
          color: isSelected ? mainColor : surfaceColor,
          animationDuration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : kThemeChangeDuration,
          borderRadius: BorderRadius.circular(cardRadius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: Icon(
                      icon,
                      size: 32,
                      color: isSelected ? onMainColor : mutedTextColor,
                    ),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: Icon(
                      isSelected
                          ? Icons.check_circle_rounded
                          : Icons.circle_outlined,
                      size: 28,
                      color: isSelected ? onMainColor : const Color(0xff6C757C),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        text,
                        style: (textStyle ?? appTextTheme.headlineMedium)!
                            .copyWith(color: foreground),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
