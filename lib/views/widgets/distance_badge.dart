import 'package:flutter/material.dart';

import '../../utils/app_constants.dart';

/// A compact colour-coded badge displaying a distance in kilometres.
///
/// Colour scale:
///  - Green  (< 5 km)  → [NeoPopColors.distanceClose]
///  - Yellow (< 20 km) → [NeoPopColors.distanceMid]
///  - Red    (≥ 20 km) → [NeoPopColors.distanceFar]
class DistanceBadge extends StatelessWidget {
  const DistanceBadge({super.key, required this.km});

  final double km;

  @override
  Widget build(BuildContext context) {
    final Color color;
    if (km < 5) {
      color = NeoPopColors.distanceClose;
    } else if (km < 20) {
      color = NeoPopColors.distanceMid;
    } else {
      color = NeoPopColors.distanceFar;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withAlpha(30),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        '${km.toStringAsFixed(1)} km',
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
