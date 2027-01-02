import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'package:app/features/food/domain/food_item.dart';
import 'package:app/l10n/l10n.dart';

/// The catalogue's category and type names in the app's language, from
/// `assets/data/product_names/<language>.json`.
///
/// Only for showing: the English names stay the keys for icons, images, the
/// saved food and the backend. A name without a translation, e.g. a type a
/// user made, shows as it is.
class ProductNames {
  const ProductNames._(this._categories, this._types);

  static const _english = ProductNames._({}, {});

  static const LocalizationsDelegate<ProductNames> delegate =
      _ProductNamesDelegate();

  /// English where the delegate isn't loaded, e.g. in tests.
  static ProductNames of(BuildContext context) =>
      Localizations.of<ProductNames>(context, ProductNames) ?? _english;

  final Map<String, String> _categories;
  final Map<String, Map<String, String>> _types;

  String category(String name) => _categories[name] ?? name;

  /// [name] is unique only within its [category].
  String type(String category, String name) => _types[category]?[name] ?? name;

  static ProductNames fromJson(Map<String, dynamic> json) => ProductNames._(
    (json['categories'] as Map<String, dynamic>).cast<String, String>(),
    {
      for (final MapEntry(:key, :value)
          in (json['types'] as Map<String, dynamic>).entries)
        key: (value as Map<String, dynamic>).cast<String, String>(),
    },
  );
}

class _ProductNamesDelegate extends LocalizationsDelegate<ProductNames> {
  const _ProductNamesDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<ProductNames> load(Locale locale) async {
    if (locale.languageCode == 'en') return ProductNames._english;
    try {
      // Not loadString, which decodes a file this size on another isolate.
      final bytes = await rootBundle.load(
        'assets/data/product_names/${locale.languageCode}.json',
      );
      return ProductNames.fromJson(
        jsonDecode(utf8.decode(bytes.buffer.asUint8List()))
            as Map<String, dynamic>,
      );
    } on Object {
      // No translation for this language yet, or an unreadable file: a
      // FlutterError, FormatException or TypeError, which would otherwise
      // break every screen under Localizations.
      return ProductNames._english;
    }
  }

  @override
  bool shouldReload(_ProductNamesDelegate old) => false;
}

extension ProductNamesContext on BuildContext {
  /// A product category's name as shown: the empty one is "Other".
  String categoryName(String category) => category.isEmpty
      ? l10n.typePickerOtherCategory
      : ProductNames.of(this).category(category);

  String typeName(String category, String type) =>
      ProductNames.of(this).type(category, type);

  /// A food's name as shown. One that is still its type's name, as it was
  /// filled in when the food was added, is that type's name in the app's
  /// language; one the user typed shows as it is.
  String foodName(FoodItem item) => item.name == item.productType
      ? typeName(item.productCategory, item.productType)
      : item.name;
}
