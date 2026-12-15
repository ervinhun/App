import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:app/core/api/api_client.dart';
import 'package:app/features/scanning/data/barcode_database_api.dart';
import 'package:dio/dio.dart';

import 'package:app/features/food/domain/product_type.dart';
import 'package:app/features/scanning/data/barcode_database_store.dart';
import 'package:app/features/scanning/data/open_food_facts_api.dart';
import 'package:app/features/scanning/data/product_lookup.dart';
import 'package:app/features/scanning/domain/scanned_product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';

const milk = ProductType(
  id: 'milk',
  name: 'Milk',
  category: 'Dairy',
  defaultExpiryDays: 7,
);
const cheese = ProductType(
  id: 'cheese',
  name: 'Cheese',
  category: 'Dairy',
  defaultExpiryDays: 30,
);
const goatCheese = ProductType(
  id: 'goat',
  name: 'Goat cheese',
  category: 'Dairy',
  defaultExpiryDays: 14,
);

File makeDb(Directory dir, String name, {String? code}) {
  final file = File('${dir.path}/$name');
  final db = sqlite3.open(file.path);
  db.execute(
    'CREATE TABLE products(code TEXT PRIMARY KEY, name TEXT, quantity TEXT, '
    'categories TEXT, product_type TEXT)',
  );
  if (code != null) {
    db.execute(
      "INSERT INTO products VALUES (?, 'Oat drink', '1 l', 'Drinks', 'Milk')",
      [code],
    );
  }
  db.close();
  return file;
}

/// Answers every request with [status] and [body], and keeps the requests.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.status, this.body);
  final int status;
  final String body;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      body,
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void apiTests() {
  group('OpenFoodFactsApi', () {
    Dio dio(_FakeAdapter a) => Dio()..httpClientAdapter = a;

    test('reads a product and sends no credentials', () async {
      final adapter = _FakeAdapter(
        200,
        '{"status":1,"product":{"product_name":"Oat drink","quantity":"1 l"}}',
      );
      final p = await OpenFoodFactsApi(dio(adapter)).lookup('5449000000996');
      expect(p, {'name': 'Oat drink', 'quantity': '1 l'});
      expect(
        adapter.requests.single.headers.containsKey('Authorization'),
        isFalse,
      );
    });

    test('404 and status 0 mean not found', () async {
      expect(
        await OpenFoodFactsApi(dio(_FakeAdapter(404, '{}'))).lookup('1'),
        isNull,
      );
      expect(
        await OpenFoodFactsApi(dio(_FakeAdapter(200, '{"status":0}')))
            .lookup('1'),
        isNull,
      );
    });

    test('other failures are thrown, so the screen can say so', () {
      expect(
        OpenFoodFactsApi(dio(_FakeAdapter(500, '{}'))).lookup('1'),
        throwsA(isA<DioException>()),
      );
    });
  });

  group('BarcodeDatabaseApi.download', () {
    late Directory dir;
    late BarcodeDatabaseStore store;

    setUp(() {
      dir = Directory.systemTemp.createTempSync('barcode_dbs');
      store = BarcodeDatabaseStore(() async => dir);
    });
    tearDown(() => dir.deleteSync(recursive: true));

    test('a file that is not a database installs nothing', () async {
      final api = BarcodeDatabaseApi(
        Dio()..httpClientAdapter = _FakeAdapter(200, '<html>'),
        store,
      );
      await expectLater(api.download('HU'), throwsFormatException);
      expect(await store.installed(), isEmpty);
      expect(dir.listSync(), isEmpty);
    });

    test('a second download of the same country is ignored', () async {
      final adapter = _FakeAdapter(500, '{}');
      final api = BarcodeDatabaseApi(Dio()..httpClientAdapter = adapter, store);
      store.startDownload('HU');
      await api.download('HU');
      expect(adapter.requests, isEmpty);
    });

    test('a failed request leaves nothing behind', () async {
      final api = BarcodeDatabaseApi(
        Dio()..httpClientAdapter = _FakeAdapter(500, '{}'),
        store,
      );
      await expectLater(api.download('HU'), throwsA(isA<ApiException>()));
      expect(dir.listSync(), isEmpty);
    });
  });
}

void main() {
  lookupTests();
  apiTests();
  test('only 8 to 14 digits are product barcodes', () {
    expect(isProductBarcode('5449000000996'), isTrue);
    expect(isProductBarcode('12345678'), isTrue);
    expect(isProductBarcode('1234567'), isFalse);
    expect(isProductBarcode('https://example.com'), isFalse);
  });

  test('the type comes only from its exact name, never from categories', () {
    expect(productTypeByName([milk, cheese], 'Cheese'), cheese);
    expect(productTypeByName([milk, cheese], 'Chees'), isNull);
    expect(productTypeByName([milk, cheese], null), isNull);
  });

  group('BarcodeDatabaseStore', () {
    late Directory dir;
    late BarcodeDatabaseStore store;

    setUp(() {
      dir = Directory.systemTemp.createTempSync('barcode_dbs');
      store = BarcodeDatabaseStore(() async => dir);
    });
    tearDown(() => dir.deleteSync(recursive: true));

    test('installs a database and finds a zero padded UPC-A', () async {
      final part = makeDb(dir, 'HU.db.part', code: '0012345678905');
      await store.install('HU', part);

      expect(await store.installed(), {'HU'});
      final row = await store.lookup('012345678905');
      expect(row?['name'], 'Oat drink');
      expect(row?['product_type'], 'Milk');
      expect(await store.lookup('99999999'), isNull);
    });

    test(
      'remembers the version it installed, and a reinstall replaces it',
      () async {
        final v1 = DateTime.utc(2026, 1, 1);
        await store.install('HU', makeDb(dir, 'HU.db.part'), version: v1);
        expect(await store.versions(), {'HU': v1});

        // An install without a version must not keep the old one.
        await store.install('HU', makeDb(dir, 'HU.db.part'));
        expect(await store.versions(), isEmpty);

        await store.install('HU', makeDb(dir, 'HU.db.part'), version: v1);
        await store.remove('HU');
        expect(dir.listSync(), isEmpty);
      },
    );

    test('flags only downloaded countries the backend rebuilt since', () async {
      final old = DateTime.utc(2026, 1, 1);
      final fresh = DateTime.utc(2026, 2, 1);
      await store.install('HU', makeDb(dir, 'HU.db.part'), version: fresh);
      await store.install('AT', makeDb(dir, 'AT.db.part'), version: old);
      await store.install('DE', makeDb(dir, 'DE.db.part')); // no record
      final container = ProviderContainer(
        overrides: [
          barcodeDatabaseStoreProvider.overrideWithValue(store),
          availableDatabasesProvider.overrideWith(
            (ref) async => [
              for (final c in ['HU', 'AT', 'DE', 'FR'])
                BarcodeDatabaseInfo(code: c, name: c, updatedAt: fresh),
            ],
          ),
        ],
      );
      addTearDown(container.dispose);
      // autoDispose: a listener keeps it alive across the awaits.
      container.listen(outdatedDatabasesProvider, (_, _) {});

      expect(await container.read(outdatedDatabasesProvider.future), {
        'AT',
        'DE',
      });
    });

    test('rejects a file that is not a database, and keeps nothing', () async {
      final part = File('${dir.path}/AT.db.part')..writeAsStringSync('<html>');
      await expectLater(store.install('AT', part), throwsFormatException);
      expect(await store.installed(), isEmpty);
      expect(part.existsSync(), isFalse);
    });

    test('clears half finished downloads, keeps installed ones', () async {
      await store.install('HU', makeDb(dir, 'HU.db.part'));
      File('${dir.path}/AT.db.part').writeAsStringSync('x');
      await store.clearPartialDownloads();
      expect(File('${dir.path}/AT.db.part').existsSync(), isFalse);
      expect(await store.installed(), {'HU'});
    });

    test('cleanup leaves a running download alone', () async {
      File('${dir.path}/AT.db.part').writeAsStringSync('x');
      File('${dir.path}/DE.db.part').writeAsStringSync('x');
      expect(store.startDownload('AT'), isTrue);
      expect(store.startDownload('AT'), isFalse);
      await store.clearPartialDownloads();
      expect(File('${dir.path}/AT.db.part').existsSync(), isTrue);
      expect(File('${dir.path}/DE.db.part').existsSync(), isFalse);
    });

    test('remove deletes it; a bad code never reaches a file name', () async {
      await store.install('HU', makeDb(dir, 'HU.db.part'));
      await store.remove('HU');
      expect(await store.installed(), isEmpty);
      expect(() => store.partFile('../x'), throwsArgumentError);
    });
  });
}

class _FakeStore extends BarcodeDatabaseStore {
  _FakeStore(this.row);
  final Map<String, Object?>? row;

  @override
  Future<Map<String, Object?>?> lookup(String code) async => row;
}

class _FakeOff extends OpenFoodFactsApi {
  _FakeOff(this.row);
  final Map<String, Object?>? row;
  int calls = 0;

  @override
  Future<Map<String, Object?>?> lookup(String code) async {
    calls++;
    return row;
  }
}

void lookupTests() {
  group('ProductLookup', () {
    const local = {'name': 'Local', 'quantity': '1 l', 'product_type': 'Milk'};
    const web = {'name': 'Web', 'quantity': null};

    test(
      'the downloaded database wins and Open Food Facts is not asked',
      () async {
        final off = _FakeOff(web);
        final p = await ProductLookup(
          _FakeStore(local),
          off,
          () async => [milk],
        ).find('5449000000996');
        expect(p?.name, 'Local');
        expect(p?.type, milk);
        expect(off.calls, 0);
      },
    );

    test('falls back to Open Food Facts, with no catalogue too', () async {
      final p = await ProductLookup(
        _FakeStore(null),
        _FakeOff(web),
        () async => throw Exception('offline'),
      ).find('5449000000996');
      expect(p?.name, 'Web');
      expect(p?.quantity, '');
      expect(p?.type, isNull);
    });

    test('a hanging catalogue does not hold up a local hit', () async {
      final p = await ProductLookup(
        _FakeStore(local),
        _FakeOff(null),
        () => Completer<List<ProductType>>().future,
        typesTimeout: const Duration(milliseconds: 50),
      ).find('5449000000996');
      expect(p?.name, 'Local');
      expect(p?.type, isNull);
    });

    test('a product without a name is not found', () async {
      final p = await ProductLookup(
        _FakeStore({'name': ' '}),
        _FakeOff(null),
        () async => [],
      ).find('5449000000996');
      expect(p, isNull);
    });
  });

  test('UPC-E expands to UPC-A', () {
    expect(upcEToUpcA('01234565'), '012345000065');
    expect(upcEToUpcA('04252614'), '042100005264');
  });
}
