import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/features/food/data/product_catalog_api.dart';
import 'package:app/features/food/domain/product_type.dart';
import 'package:app/features/scanning/data/barcode_database_store.dart';
import 'package:app/features/scanning/data/open_food_facts_api.dart';
import 'package:app/features/scanning/domain/scanned_product.dart';

/// Looks a barcode up in the downloaded databases, then on Open Food Facts.
class ProductLookup {
  ProductLookup(
    this._store,
    this._off,
    this._types, {
    this.typesTimeout = const Duration(seconds: 2),
  });

  final BarcodeDatabaseStore _store;
  final OpenFoodFactsApi _off;
  final Future<List<ProductType>> Function() _types;

  /// Offline, the catalogue request hangs until its connect timeout; a scan
  /// found on the phone must not wait for that.
  final Duration typesTimeout;

  /// Null when nobody knows the barcode. Throws a [DioException] when it isn't
  /// in a downloaded database and Open Food Facts can't be reached.
  Future<ScannedProduct?> find(String code) async {
    final row = await _store.lookup(code) ?? await _off.lookup(code);
    if (row == null) return null;
    final name = '${row['name'] ?? ''}'.trim();
    if (name.isEmpty) return null;
    // Without the catalogue the form just asks for the type.
    var types = <ProductType>[];
    try {
      types = await _types().timeout(typesTimeout);
    } catch (_) {}
    return ScannedProduct(
      name: name,
      quantity: '${row['quantity'] ?? ''}'.trim(),
      type: productTypeByName(types, row['product_type'] as String?),
    );
  }
}

final productLookupProvider = Provider<ProductLookup>(
  (ref) => ProductLookup(
    ref.watch(barcodeDatabaseStoreProvider),
    ref.watch(openFoodFactsApiProvider),
    () => ref.read(productTypesProvider.future),
  ),
);
