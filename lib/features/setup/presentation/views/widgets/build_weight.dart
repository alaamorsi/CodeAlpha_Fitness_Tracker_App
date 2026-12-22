import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_number_wheel.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_question.dart';
import 'package:flutter/material.dart';

class BuildWeight extends StatefulWidget {
  const BuildWeight({super.key});

  @override
  State<BuildWeight> createState() => _BuildWeightState();
}

class _BuildWeightState extends State<BuildWeight> {
  final int minWeight = 40;
  final int maxWeight = 200;
  int selectedWeight = 70;

  @override
  Widget build(BuildContext context) {
    return BuildQuestion(
      title: 'Enter your weight',
      subtitle: 'Scroll to choose your weight in kilograms.',
      child: BuildNumberWheel(
        min: minWeight,
        max: maxWeight,
        selected: selectedWeight,
        unit: 'kg',
        onChanged: (int value) {
          setState(() {
            selectedWeight = value;
          });
        },
      ),
    );
  }
}
