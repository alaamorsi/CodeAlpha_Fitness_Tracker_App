import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BottomNavTab {
  final IconData icon;
  final String text;

  const BottomNavTab({required this.icon, required this.text});
}

class BuildBottomNav extends StatelessWidget {
  final int selectedIndex;
  final List<BottomNavTab> tabs;
  final void Function(int index) onTabChange;

  const BuildBottomNav({
    super.key,
    required this.selectedIndex,
    required this.tabs,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: backgroundColor,
        border: Border(top: BorderSide(color: lineColor)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
          child: Row(
            children: [
              for (int i = 0; i < tabs.length; i++)
                Expanded(child: _buildTab(context, i)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(BuildContext context, int index) {
    final BottomNavTab tab = tabs[index];
    final bool selected = index == selectedIndex;
    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: selected,
        child: InkWell(
          borderRadius: BorderRadius.circular(controlRadius),
          onTap: () {
            HapticFeedback.selectionClick();
            onTabChange(index);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : const Duration(milliseconds: 200),
                  width: 60,
                  height: 32,
                  decoration: BoxDecoration(
                    color: selected ? mainColor : const Color(0x00D7FF3E),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    tab.icon,
                    size: 24,
                    color: selected ? onMainColor : mutedTextColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  tab.text,
                  maxLines: 1,
                  style: appTextTheme.labelMedium!.copyWith(
                    color: selected ? textColor : mutedTextColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
