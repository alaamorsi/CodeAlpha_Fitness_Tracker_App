import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_number_wheel.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/widgets/build_question.dart';
import 'package:flutter/material.dart';

class BuildAge extends StatefulWidget {
  const BuildAge({super.key});

  @override
  State<BuildAge> createState() => _BuildAgeState();
}

class _BuildAgeState extends State<BuildAge> {
  final int minAge = 15;
  final int maxAge = 80;
  int selectedAge = 22;

  @override
  Widget build(BuildContext context) {
    return BuildQuestion(
      title: 'Enter your age',
      subtitle: 'Scroll to choose your age in years.',
      child: BuildNumberWheel(
        min: minAge,
        max: maxAge,
        selected: selectedAge,
        unit: 'years',
        onChanged: (int value) {
          setState(() {
            selectedAge = value;
          });
        },
      ),
    );
  }
}
