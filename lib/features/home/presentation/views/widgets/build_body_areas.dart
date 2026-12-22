import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_home_item.dart';
import 'package:flutter/material.dart';

/// The six body areas as a mosaic: one tall beside two short, one wide, then
/// two side by side.
class BuildBodyAreas extends StatelessWidget {
  final List<String> images;
  final List<String> titles;
  final void Function(int index) onTap;

  const BuildBodyAreas({
    super.key,
    required this.images,
    required this.titles,
    required this.onTap,
  });

  static const double _gap = 12.0;

  // Where each photo keeps its subject when cropped.
  static const List<Alignment> _focus = [
    Alignment(0, -0.35),
    Alignment(0.1, -0.7),
    Alignment(0.9, 0.2),
    Alignment(0, -0.75),
    Alignment(0, -0.45),
    Alignment(0, 0.1),
  ];

  // The chest photo is shot from far away.
  static const List<double> _zoom = [1.6, 1, 1, 1, 1, 1];

  Widget _area(int index) => BuildHomeItem(
        image: images[index],
        text: titles[index],
        alignment: _focus[index],
        zoom: _zoom[index],
        onTap: () => onTap(index),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 288,
          child: Row(
            children: [
              Expanded(child: _area(0)),
              const SizedBox(width: _gap),
              Expanded(
                child: Column(
                  children: [
                    Expanded(child: _area(1)),
                    const SizedBox(height: _gap),
                    Expanded(child: _area(2)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: _gap),
        SizedBox(height: 176, width: double.infinity, child: _area(3)),
        const SizedBox(height: _gap),
        SizedBox(
          height: 208,
          child: Row(
            children: [
              Expanded(child: _area(4)),
              const SizedBox(width: _gap),
              Expanded(child: _area(5)),
            ],
          ),
        ),
      ],
    );
  }
}
