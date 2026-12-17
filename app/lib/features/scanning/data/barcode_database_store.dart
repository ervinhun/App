import 'dart:io';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/features/scanning/data/barcode_database_api.dart';

/// The per-country product databases the backend built, downloaded as
/// `<code>.db` files, each with a `products(code, name, quantity,
/// product_type)` table, where `product_type` is a product type's name.
class BarcodeDatabaseStore {
  BarcodeDatabaseStore([Future<Directory> Function()? root])
    : _root = root ?? _defaultRoot;

  final Future<Directory> Function() _root;

  static Future<Directory> _defaultRoot() async {
    final base = await getApplicationSupportDirectory();
    return Directory('${base.path}/barcode_dbs').create(recursive: true);
  }

  /// A code comes from the server and ends up in a file name.
  static bool isValidCode(String code) => RegExp(r'^[A-Z]{2}$').hasMatch(code);

  Future<File> _file(String code, {String ext = 'db'}) async {
    if (!isValidCode(code)) throw ArgumentError.value(code, 'code');
    return File('${(await _root()).path}/$code.$ext');
  }

  /// Codes of the downloaded countries.
  Future<Set<String>> installed() async => {
    await for (final f in (await _root()).list())
      if (f is File && f.path.endsWith('.db'))
        f.uri.pathSegments.last.replaceAll('.db', ''),
  }.where(isValidCode).toSet();

  /// Where a download goes before it's checked and moved into place.
  Future<File> partFile(String code) => _file(code, ext: 'db.part');

  final _downloading = <String>{};

  /// Claims [code] for a download; false when one is already running, since
  /// two would write the same `.part` file.
  bool startDownload(String code) => _downloading.add(code);

  void endDownload(String code) => _downloading.remove(code);

  /// Deletes downloads an app kill left half done, but not a running one.
  Future<void> clearPartialDownloads() async {
    await for (final f in (await _root()).list()) {
      if (f is! File || !f.path.endsWith('.db.part')) continue;
      final code = f.uri.pathSegments.last.replaceAll('.db.part', '');
      if (_downloading.contains(code)) continue;
      try {
        await f.delete();
      } on FileSystemException {
        // Already gone: a cancelled download cleaned up at the same moment.
      }
    }
  }

  /// When the backend built each downloaded database, as recorded at install.
  /// A database without a record (installed by an older app) has no entry.
  Future<Map<String, DateTime>> versions() async {
    final out = <String, DateTime>{};
    for (final code in await installed()) {
      final f = await _file(code, ext: 'version');
      final v = await f.exists()
          ? DateTime.tryParse((await f.readAsString()).trim())
          : null;
      if (v != null) out[code] = v;
    }
    return out;
  }

  /// Moves a finished download in place, unless it isn't a usable database.
  /// [version] is the backend's build date of the file, kept to spot updates.
  Future<void> install(String code, File part, {DateTime? version}) async {
    final path = part.path;
    try {
      // Reads the whole file, so not on the UI thread.
      await Isolate.run(() {
        final db = sqlite3.open(path, mode: OpenMode.readOnly);
        try {
          final check = db.select('PRAGMA quick_check(1)');
          if (check.first.values.first != 'ok') throw const FormatException();
          db.select('SELECT code FROM products LIMIT 1');
        } finally {
          db.close();
        }
      });
    } catch (e) {
      await part.delete();
      throw const FormatException('The downloaded database is not valid.');
    }
    final versionFile = await _file(code, ext: 'version');
    // An older record would claim the new file is newer than it is.
    if (await versionFile.exists()) await versionFile.delete();
    await part.rename((await _file(code)).path);
    if (version != null) {
      await versionFile.writeAsString(version.toUtc().toIso8601String());
    }
  }

  Future<void> remove(String code) async {
    for (final ext in ['db', 'version']) {
      final f = await _file(code, ext: ext);
      if (await f.exists()) await f.delete();
    }
  }

  /// The first product with [code] in any downloaded database, as a column ->
  /// value map; null when none has it. A UPC-A scan arrives as 12 digits but is
  /// stored zero padded to 13.
  Future<Map<String, Object?>?> lookup(String code) async {
    for (final country in await installed()) {
      try {
        final db = sqlite3.open(
          (await _file(country)).path,
          mode: OpenMode.readOnly,
        );
        try {
          final rows = db.select(
            'SELECT * FROM products WHERE code IN (?, ?) LIMIT 1',
            [code, code.padLeft(13, '0')],
          );
          if (rows.isNotEmpty) return Map.of(rows.first);
        } finally {
          db.close();
        }
      } on SqliteException catch (e) {
        // One broken file must not stop the others.
        debugPrint('Could not read the $country database: $e');
      }
    }
    return null;
  }
}

final barcodeDatabaseStoreProvider = Provider<BarcodeDatabaseStore>(
  (ref) => BarcodeDatabaseStore(),
);

/// Codes of the downloaded countries. Invalidate after a download or delete.
final installedDatabasesProvider = FutureProvider.autoDispose<Set<String>>(
  (ref) => ref.watch(barcodeDatabaseStoreProvider).installed(),
);

/// Downloaded countries whose database the backend has rebuilt since. One that
/// was installed without a record counts as outdated once.
final outdatedDatabasesProvider = FutureProvider.autoDispose<Set<String>>((
  ref,
) async {
  final installed = await ref.watch(installedDatabasesProvider.future);
  // Nothing downloaded: no reason to ask the backend.
  if (installed.isEmpty) return {};
  final versions = await ref.watch(barcodeDatabaseStoreProvider).versions();
  final List<BarcodeDatabaseInfo> available;
  try {
    available = await ref.watch(availableDatabasesProvider.future);
  } on ApiException {
    return {}; // Offline: a badge is not worth an error.
  }
  return {
    for (final info in available)
      if (installed.contains(info.code) &&
          info.updatedAt != null &&
          (versions[info.code]?.isBefore(info.updatedAt!) ?? true))
        info.code,
  };
});
