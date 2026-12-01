import 'package:flutter/material.dart';

abstract class AppConstants {}

abstract class AppColors {
  final Color primary = const Color(0xFF434F80);
  final Color primaryLight = const Color(0xFF819BD8);
  final Color secondary = const Color(0xFFF8FCFF);
  final Color lightYellow = const Color(0xFFFFF5C9);
  final Color green = const Color(0xFF009688);
}

/// NeoPOP design tokens used throughout the Job Nearby feature.
abstract class NeoPopColors {
  /// Near-black background — base surface for all NeoPOP screens.
  static const Color background = Color(0xFF0D0D0D);

  /// Elevated card / sheet surface (slightly lighter than background).
  static const Color surface = Color(0xFF1A1A1A);

  /// Subtle border / divider colour.
  static const Color border = Color(0xFF2E2E2E);

  /// CRED signature yellow — primary CTA and accent.
  static const Color accentYellow = Color(0xFFFFEB34);

  /// Muted shadow for the yellow accent (bottom/right of NeoPopButton).
  static const Color accentYellowShadow = Color(0xFFB8A800);

  /// Green accent — distance badges, secondary CTA.
  static const Color accentGreen = Color(0xFF8DD04A);

  /// Shadow for the green accent.
  static const Color accentGreenShadow = Color(0xFF4F7A25);

  /// On-dark primary text.
  static const Color textPrimary = Color(0xFFFFFFFF);

  /// On-dark secondary / hint text.
  static const Color textSecondary = Color(0xFF9E9E9E);

  /// Close-distance badge (< 5 km).
  static const Color distanceClose = Color(0xFF8DD04A);

  /// Medium-distance badge (5–20 km).
  static const Color distanceMid = Color(0xFFFFEB34);

  /// Far-distance badge (> 20 km).
  static const Color distanceFar = Color(0xFFE57373);
}
