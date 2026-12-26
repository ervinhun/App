import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/features/scanning/data/barcode_database_store.dart';

/// A country database the backend offers.
class BarcodeDatabaseInfo {
  const BarcodeDatabaseInfo({
    required this.code,
    required this.name,
    this.sizeBytes,
    this.productCount,
    this.updatedAt,
  });

  /// ISO 3166-1 alpha-2, upper case.
  final String code;
  final String name;
  final int? sizeBytes;
  final int? productCount;

  /// When the backend last built it.
  final DateTime? updatedAt;
}

/// `/api/barcode-databases` on the backend; see docs/barcode-scanning-backend.md.
class BarcodeDatabaseApi {
  BarcodeDatabaseApi(this._dio, this._store);

  final Dio _dio;
  final BarcodeDatabaseStore _store;

  /// Throws [ApiException] on failure.
  Future<List<BarcodeDatabaseInfo>> available() async {
    try {
      final res = await _dio.get<List<dynamic>>('/api/barcode-databases');
      return [
        for (final c in res.data!.cast<Map<String, dynamic>>())
          if (c['code'] is String &&
              c['name'] is String &&
              BarcodeDatabaseStore.isValidCode(c['code'] as String))
            BarcodeDatabaseInfo(
              code: c['code'] as String,
              name: c['name'] as String,
              sizeBytes: c['sizeBytes'] as int?,
              productCount: c['productCount'] as int?,
              updatedAt: DateTime.tryParse('${c['updatedAt']}'),
            ),
      ];
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  /// Downloads and installs [code]; [version] is its [BarcodeDatabaseInfo.updatedAt].
  /// Throws [ApiException] (or a
  /// [FormatException] for a file that isn't a database) and leaves nothing
  /// half installed.
  Future<void> download(
    String code, {
    DateTime? version,
    void Function(double)? onProgress,
    CancelToken? cancelToken,
  }) async {
    // Already downloading: the second request would write the same file.
    if (!_store.startDownload(code)) return;
    final part = await _store.partFile(code);
    try {
      await _dio.download(
        '/api/barcode-databases/$code/download',
        part.path,
        cancelToken: cancelToken,
        // Databases are tens of MB: the default 15 s idle limit still applies.
        onReceiveProgress: (got, total) {
          if (total > 0) onProgress?.call(got / total);
        },
      );
      await _store.install(code, part, version: version);
    } on DioException catch (e) {
      if (await part.exists()) await part.delete();
      throw ApiException.fromDio(e);
    } on FileSystemException {
      if (await part.exists()) await part.delete();
      rethrow;
    } finally {
      _store.endDownload(code);
    }
  }
}

final barcodeDatabaseApiProvider = Provider<BarcodeDatabaseApi>(
  (ref) => BarcodeDatabaseApi(
    ref.watch(dioProvider),
    ref.watch(barcodeDatabaseStoreProvider),
  ),
);

final availableDatabasesProvider =
    FutureProvider.autoDispose<List<BarcodeDatabaseInfo>>(
      (ref) => ref.watch(barcodeDatabaseApiProvider).available(),
    );
