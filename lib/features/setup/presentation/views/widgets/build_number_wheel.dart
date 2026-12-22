import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/cupertino.dart';

/// A wheel of large numbers. The chosen one sits between two rules with its
/// unit beside it.
class BuildNumberWheel extends StatefulWidget {
  final int min;
  final int max;
  final int selected;
  final String unit;
  final void Function(int value) onChanged;

  const BuildNumberWheel({
    super.key,
    required this.min,
    required this.max,
    required this.selected,
    required this.unit,
    required this.onChanged,
  });

  @override
  State<BuildNumberWheel> createState() => _BuildNumberWheelState();
}

class _BuildNumberWheelState extends State<BuildNumberWheel> {
  late final FixedExtentScrollController scrollController =
      FixedExtentScrollController(initialItem: widget.selected - widget.min);

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double extent = MediaQuery.textScalerOf(context).scale(92);
    return CupertinoPicker.builder(
      scrollController: scrollController,
      itemExtent: extent,
      diameterRatio: 2.6,
      squeeze: 1.0,
      backgroundColor: backgroundColor,
      selectionOverlay: _buildSelection(),
      onSelectedItemChanged: (int index) =>
          widget.onChanged(widget.min + index),
      childCount: widget.max - widget.min + 1,
      itemBuilder: (context, index) {
        final int value = widget.min + index;
        final bool isSelected = value == widget.selected;
        return Center(
          child: Text(
            '$value',
            semanticsLabel: '$value ${widget.unit}',
            style: isSelected
                ? appTextTheme.displayLarge!
                    .copyWith(fontSize: 84, color: mainColor, height: 1.0)
                : appTextTheme.displaySmall,
          ),
        );
      },
    );
  }

  Widget _buildSelection() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 4),
      decoration: const BoxDecoration(
        border: Border.symmetric(horizontal: BorderSide(color: lineColor)),
      ),
      child: ExcludeSemantics(
        child: Text(
          widget.unit,
          style: appTextTheme.headlineSmall!.copyWith(color: mutedTextColor),
        ),
      ),
    );
  }
}
