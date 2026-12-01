/// Where a food's photo is, from its product category and type, as seeded by
/// the backend (DataAccess/Seed/foodkeeper.json).
///
/// The photos are in assets/images/food/, named
/// `<category-slug>_<type-slug>.webp`, with manifest.json listing them all. A
/// few seeded types and every user-made one have no photo; show [FoodIcons]
/// for those.
abstract final class FoodImages {
  static const directory = 'assets/images/food';

  /// The path the photo for this type would have. The file may not exist.
  static String path({required String category, required String type}) {
    var name = '${_slug(category)}_${_slug(type)}';
    // The generator cuts names at 80 characters.
    if (name.length > 80) name = name.substring(0, 80);
    return '$directory/${name.replaceAll(_trailingDashes, '')}.webp';
  }

  static final _notLetterOrDigit = RegExp('[^a-z0-9]+');
  static final _edgeDashes = RegExp(r'^-+|-+$');
  static final _trailingDashes = RegExp(r'-+$');

  /// "Milk (plain or flavored)" → "milk-plain-or-flavored".
  static String _slug(String text) => text
      .toLowerCase()
      .replaceAll(_notLetterOrDigit, '-')
      .replaceAll(_edgeDashes, '');
}
