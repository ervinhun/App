/// Spacing, sizes and corner radii, so screens never hard-code a number.
abstract final class AppDimens {
  static const spaceXs = 4.0;
  static const spaceS = 8.0;
  static const spaceM = 12.0;
  static const spaceL = 16.0;
  static const spaceXl = 24.0;

  /// Space around a page's content.
  static const pagePadding = 16.0;

  static const radiusTile = 16.0;

  /// A settings row: its minimum height and the icon beside its label.
  static const tileMinHeight = 56.0;
  static const tileIconSize = 22.0;
  static const chevronSize = 20.0;

  static const borderWidth = 1.0;

  /// Gap above the iOS settings sheet, as a share of the screen height. Close to
  /// a native sheet's. Setting any value also stops the page behind the sheet
  /// from shrinking.
  static const sheetTopGap = 0.08;

  /// Width reserved for the text "Close" button in a sheet's app bar.
  static const closeButtonWidth = 88.0;
}
