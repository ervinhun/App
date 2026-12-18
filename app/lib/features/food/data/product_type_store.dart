import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/core/db/app_database.dart';
import 'package:app/features/food/domain/product_type.dart';

/// The product catalogue on this device, so the type picker works offline,
/// even before the backend was ever reached: the one bundled with the app
/// until the backend's has been fetched, then the backend's.
class ProductTypeStore {
  ProductTypeStore(this._db, {Future<List<ProductType>> Function()? bundled})
    : _bundled = bundled ?? bundledProductTypes;

  final AppDatabase _db;
  final Future<List<ProductType>> Function() _bundled;

  /// The catalogue, sorted by category, then name. Fills an empty store with
  /// the bundled one.
  Future<List<ProductType>> read() async {
    var rows = await _db.select(_db.productTypes).get();
    if (rows.isEmpty) {
      // Read before the transaction, which would hold up the food meanwhile.
      final bundled = await _bundled();
      rows = await _db.transaction(() async {
        // Unless the backend's arrived meanwhile.
        final saved = await _db.select(_db.productTypes).get();
        if (saved.isNotEmpty) return saved;
        await _insert(bundled);
        return _db.select(_db.productTypes).get();
      });
    }
    return sorted([for (final row in rows) _toType(row)]);
  }

  /// Replaces the catalogue with the backend's.
  Future<void> replaceWith(List<ProductType> types) =>
      _db.transaction(() async {
        await _db.delete(_db.productTypes).go();
        await _insert(types);
      });

  Future<void> _insert(List<ProductType> types) => _db.batch(
    (batch) => batch.insertAll(_db.productTypes, [
      for (final type in types)
        ProductTypesCompanion.insert(
          id: Value(type.id),
          category: type.category,
          name: type.name,
          defaultExpiryDays: type.defaultExpiryDays,
          pantryExpiryDays: Value(type.pantryExpiryDays),
          fridgeExpiryDays: Value(type.fridgeExpiryDays),
          freezerExpiryDays: Value(type.freezerExpiryDays),
        ),
    ]),
  );

  static ProductType _toType(ProductTypeRow row) => ProductType(
    id: row.id,
    name: row.name,
    category: row.category,
    defaultExpiryDays: row.defaultExpiryDays,
    pantryExpiryDays: row.pantryExpiryDays,
    fridgeExpiryDays: row.fridgeExpiryDays,
    freezerExpiryDays: row.freezerExpiryDays,
  );

  /// Sorted by category, then name, as the type picker lists them.
  static List<ProductType> sorted(List<ProductType> types) => types
    ..sort(
      (a, b) => a.category != b.category
          ? a.category.compareTo(b.category)
          : a.name.compareTo(b.name),
    );
}

/// The catalogue bundled with the app: the backend's seed, the USDA
/// FoodKeeper data (Backend/DataAccess/Seed/foodkeeper.json), without the
/// backend's ids.
Future<List<ProductType>> bundledProductTypes() async {
  // Not loadString, which decodes a file this size on another isolate.
  final bytes = await rootBundle.load('assets/data/foodkeeper.json');
  final json = utf8.decode(bytes.buffer.asUint8List());
  return [
    for (final category
        in (jsonDecode(json) as List<dynamic>).cast<Map<String, dynamic>>())
      for (final type
          in (category['types'] as List<dynamic>).cast<Map<String, dynamic>>())
        ProductType(
          name: type['name'] as String,
          category: category['name'] as String,
          // As the backend seeds it.
          defaultExpiryDays:
              (type['fridgeDays'] ?? type['pantryDays'] ?? type['freezerDays'])
                  as int,
          pantryExpiryDays: type['pantryDays'] as int?,
          fridgeExpiryDays: type['fridgeDays'] as int?,
          freezerExpiryDays: type['freezerDays'] as int?,
        ),
  ];
}

final productTypeStoreProvider = Provider<ProductTypeStore>(
  (ref) => ProductTypeStore(ref.watch(appDatabaseProvider)),
);
