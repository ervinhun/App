import 'package:flutter/painting.dart';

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

  /// Page titles ("Settings").
  static TextStyle title(Color color) =>
      nunito(28, FontWeight.w800, color, height: 1.2);

  /// A row's label or any normal text.
  static TextStyle body(Color color) =>
      nunito(16, FontWeight.w600, color, height: 1.3);

  /// Secondary lines under a label.
  static TextStyle caption(Color color) =>
      nunito(13, FontWeight.w500, color, height: 1.3);

  /// Small caps heading above a group of rows.
  static TextStyle sectionLabel(Color color) =>
      nunito(12, FontWeight.w800, color).copyWith(letterSpacing: 0.8);
}
