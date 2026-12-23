import 'package:flutter/painting.dart';

import 'package:app/core/theme/app_colors.dart';

/// Text styles for the design's fonts.
///
/// The bundled fonts are variable fonts, so each style sets the `wght` axis as
/// well as [FontWeight]; otherwise some platforms render every weight as Regular.
abstract final class AppText {
  static TextStyle nunito(
    double size,
    FontWeight weight,
    Color color, {
    double? height,
  }) => TextStyle(
    fontFamily: 'Nunito',
    fontSize: size,
    fontWeight: weight,
    fontVariations: [FontVariation.weight(weight.value.toDouble())],
    color: color,
    height: height,
  );

  /// The FridgeFriend wordmark: 18.3 in the header, 32 on the login screen.
  static TextStyle brand(Color color, {double size = 18.333}) => TextStyle(
    fontFamily: 'Bricolage Grotesque',
    fontSize: size,
    fontWeight: FontWeight.w800,
    fontVariations: const [
      FontVariation.weight(800),
      FontVariation('opsz', 14),
      FontVariation('wdth', 100),
    ],
    letterSpacing: -0.03 * size,
    color: color,
  );

  /// A screen's heading, e.g. "No fridge space yet".
  static final pageTitle = nunito(24, FontWeight.w800, AppColors.textPrimary);

  /// A sheet's or section's heading, e.g. "Invite people to Home".
  static final title = nunito(20, FontWeight.w800, AppColors.textPrimary);

  /// Explaining text under a heading.
  static final secondary = nunito(14, FontWeight.w600, AppColors.textSecondary);

  /// A code to read out or type in: the invite code.
  static final code = nunito(36, FontWeight.w800, AppColors.brandPrimary);

  /// A field's name and value, e.g. "Eat by  4 Dec" in the food details.
  static final fieldName = nunito(14, FontWeight.w800, AppColors.textSecondary);
  static final fieldValue = nunito(14, FontWeight.w600, AppColors.textPrimary);

  /// Figma's `Label/Large`: filter chips.
  static TextStyle labelLarge(Color color) => TextStyle(
    fontFamily: 'Figtree',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontVariations: const [FontVariation.weight(600)],
    height: 20 / 14,
    letterSpacing: 0.1,
    color: color,
  );
}
