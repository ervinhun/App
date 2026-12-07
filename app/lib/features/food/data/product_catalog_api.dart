import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/features/food/data/product_type_store.dart';
import 'package:app/features/food/domain/product_type.dart';

/// The backend's product catalogue: `/api/product-categories` and
/// `/api/product-types`. Throws [ApiException] on failure.
class ProductCatalogApi {
  ProductCatalogApi(this._dio);

  final Dio _dio;

  /// Every product type with its category's name, sorted by category, then
  /// name.
  Future<List<ProductType>> productTypes() async {
    try {
      final [categories, types] = await Future.wait([
        _dio.get<List<dynamic>>('/api/product-categories'),
        _dio.get<List<dynamic>>('/api/product-types'),
      ]);
      final categoryNames = {
        for (final c in categories.data!.cast<Map<String, dynamic>>())
          c['id'] as String: c['name'] as String,
      };
      return ProductTypeStore.sorted([
        for (final t in types.data!.cast<Map<String, dynamic>>())
          ProductType(
            id: t['id'] as String,
            name: t['name'] as String,
            category: categoryNames[t['categoryId']] ?? '',
            defaultExpiryDays: t['defaultExpiryDays'] as int,
            pantryExpiryDays: t['pantryExpiryDays'] as int?,
            fridgeExpiryDays: t['fridgeExpiryDays'] as int?,
            freezerExpiryDays: t['freezerExpiryDays'] as int?,
          ),
      ]);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}

final productCatalogApiProvider = Provider<ProductCatalogApi>(
  (ref) => ProductCatalogApi(ref.watch(dioProvider)),
);

/// The catalogue: the copy on this device first, which is the one bundled
/// with the app until the backend's was fetched, then the backend's, which
/// replaces it. Loaded on every launch, see `main.dart`.
final productTypesProvider = StreamProvider<List<ProductType>>((ref) async* {
  final api = ref.watch(productCatalogApiProvider);

  // Only once it could be read: without a database, there's none to save to.
  ProductTypeStore? store;
  try {
    final opened = ref.watch(productTypeStoreProvider);
    yield await opened.read();
    store = opened;
  } catch (e) {
    // No database here, e.g. on the web, which needs setting up for one: the
    // bundled catalogue still works offline.
    debugPrint('Could not read the product types on this device: $e');
    yield ProductTypeStore.sorted(await bundledProductTypes());
  }

  final List<ProductType> fresh;
  try {
    fresh = await api.productTypes();
  } catch (e) {
    debugPrint('Could not refresh the product types: $e');
    return;
  }
  // A backend not seeded yet: the copy here is better than none.
  if (fresh.isEmpty) return;
  try {
    await store?.replaceWith(fresh);
  } catch (e) {
    debugPrint('Could not save the product types: $e');
  }
  yield fresh;
});
