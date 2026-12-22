import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_number_wheel.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_question.dart';
import 'package:flutter/material.dart';

class BuildHeight extends StatefulWidget {
  const BuildHeight({super.key});

  @override
  State<BuildHeight> createState() => _BuildHeightState();
}

class _BuildHeightState extends State<BuildHeight> {
  final int minHeight = 140;
  final int maxHeight = 220;
  int selectedHeight = 175;

  @override
  Widget build(BuildContext context) {
    return BuildQuestion(
      title: 'Enter your height',
      subtitle: 'Scroll to choose your height in centimetres.',
      child: BuildNumberWheel(
        min: minHeight,
        max: maxHeight,
        selected: selectedHeight,
        unit: 'cm',
        onChanged: (int value) {
          setState(() {
            selectedHeight = value;
          });
        },
      ),
    );
  }
}
