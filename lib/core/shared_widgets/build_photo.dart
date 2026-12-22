import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:flutter/material.dart';

// Pulls every photo toward graphite, so shots from different gyms read as one
// set. This is a 50% saturation matrix.
const List<double> _halfSaturation = [
  0.6063, 0.3576, 0.0361, 0, 0, //
  0.1063, 0.8576, 0.0361, 0, 0, //
  0.1063, 0.3576, 0.5361, 0, 0, //
  0, 0, 0, 1, 0, //
];

/// A bundled photo that fills its parent with the app's shared treatment.
///
/// [scrim] is how dark the bottom edge gets, for text placed over the photo.
class BuildPhoto extends StatelessWidget {
  final String image;
  final Alignment alignment;
  final double scrim;

  /// Above 1.0 the photo is cropped closer around [alignment].
  final double zoom;
  final Color scrimColor;

  const BuildPhoto({
    super.key,
    required this.image,
    this.alignment = Alignment.center,
    this.scrim = 0.0,
    this.zoom = 1.0,
    this.scrimColor = backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: ColoredBox(
        color: surfaceColor,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColorFiltered(
              colorFilter: const ColorFilter.matrix(_halfSaturation),
              // The originals are up to 6000 px wide: decode a screen-sized one.
              child: Transform.scale(
                scale: zoom,
                alignment: alignment,
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  alignment: alignment,
                  cacheWidth: 1200,
                ),
              ),
            ),
            if (scrim > 0)
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.3, 0.98],
                    colors: [
                      scrimColor.withAlpha(0),
                      scrimColor.withAlpha((scrim * 255).round()),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
