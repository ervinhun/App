import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The Open Food Facts web API, used when no downloaded database has a barcode.
///
/// Its own [Dio], not the app's: that one carries the user's access token, and
/// only the barcode may go to Open Food Facts.
class OpenFoodFactsApi {
  OpenFoodFactsApi([Dio? dio])
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://world.openfoodfacts.org',
              connectTimeout: const Duration(seconds: 8),
              receiveTimeout: const Duration(seconds: 10),
              headers: {'User-Agent': 'FridgeFriend/1.0'},
            ),
          );

  final Dio _dio;

  /// `name` and `quantity` of [code]; null when unknown. Throws a
  /// [DioException] when Open Food Facts can't be reached.
  Future<Map<String, Object?>?> lookup(String code) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        '/api/v2/product/${Uri.encodeComponent(code)}.json',
        queryParameters: {'fields': 'product_name,quantity'},
      );
      final data = res.data;
      if (data == null || data['status'] != 1) return null;
      final p = data['product'] as Map<String, dynamic>;
      return {'name': p['product_name'], 'quantity': p['quantity']};
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }
}

final openFoodFactsApiProvider = Provider<OpenFoodFactsApi>(
  (ref) => OpenFoodFactsApi(),
);
