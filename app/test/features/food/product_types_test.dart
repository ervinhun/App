import 'package:app/core/api/api_client.dart';
import 'package:app/core/db/app_database.dart';
import 'package:app/features/food/data/product_catalog_api.dart';
import 'package:app/features/food/data/product_type_store.dart';
import 'package:app/features/food/domain/product_type.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const milk = ProductType(
  id: 'milk',
  name: 'Milk',
  category: 'Dairy & Eggs',
  defaultExpiryDays: 7,
  fridgeExpiryDays: 7,
  freezerExpiryDays: 90,
);
const eggs = ProductType(
  id: 'eggs',
  name: 'Eggs (in shell)',
  category: 'Dairy & Eggs',
  defaultExpiryDays: 35,
);

/// Milk as the app bundles it, without the backend's id.
const bundledMilk = ProductType(
  name: 'Milk',
  category: 'Dairy & Eggs',
  defaultExpiryDays: 7,
  fridgeExpiryDays: 7,
  freezerExpiryDays: 90,
);

class FakeProductCatalogApi implements ProductCatalogApi {
  FakeProductCatalogApi([this.types]);

  /// Null when the backend can't be reached.
  List<ProductType>? types;

  @override
  Future<List<ProductType>> productTypes() async =>
      types ?? (throw ApiException("Can't reach the server."));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppDatabase db;
  late ProductTypeStore store;
  late FakeProductCatalogApi api;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    db = AppDatabase(NativeDatabase.memory());
    store = ProductTypeStore(db, bundled: () async => [bundledMilk]);
  });

  tearDown(() => db.close());

  /// Every list the provider shows until it settles.
  Future<List<List<String?>>> load({bool noDatabase = false}) async {
    final c = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        productTypeStoreProvider.overrideWith(
          (ref) => noDatabase
              // As drift fails on the web without its setup.
              ? throw ArgumentError('No database on this platform.')
              : store,
        ),
        productCatalogApiProvider.overrideWithValue(api),
      ],
    );
    final shown = <List<String?>>[];
    c.listen(productTypesProvider, (_, next) {
      if (next case AsyncData(:final value)) {
        shown.add([for (final type in value) type.id ?? type.name]);
      }
    });
    await pumpEventQueue();
    return shown;
  }

  test('first launch, offline: shows the bundled types', () async {
    api = FakeProductCatalogApi();

    expect(await load(), [
      ['Milk'],
    ]);
  });

  test("first launch, online: the backend's types replace them", () async {
    api = FakeProductCatalogApi([milk, eggs]);

    expect(await load(), [
      ['Milk'],
      ['milk', 'eggs'],
    ]);
    expect([for (final type in await store.read()) type.id], ['eggs', 'milk']);
  });

  test("later launches, offline: shows the backend's types", () async {
    await store.replaceWith([milk, eggs]);
    api = FakeProductCatalogApi();

    expect(await load(), [
      ['eggs', 'milk'],
    ]);
  });

  test('a backend without types leaves the ones here', () async {
    api = FakeProductCatalogApi([]);

    expect(await load(), [
      ['Milk'],
    ]);
    expect(await store.read(), hasLength(1));
  });

  test(
    "without a database, shows the bundled types, then the backend's",
    () async {
      api = FakeProductCatalogApi([milk]);

      final shown = await load(noDatabase: true);

      expect(shown.first, hasLength(651));
      expect(shown.last, ['milk']);
    },
  );

  test("the bundled catalogue is the backend's seed", () async {
    final types = await bundledProductTypes();

    expect(types, hasLength(651));
    expect({for (final type in types) type.category}, hasLength(16));
    expect(types.map((type) => type.id), everyElement(isNull));
    // Without a fridge time, it keeps its pantry time by default.
    final bagel = types.singleWhere(
      (type) => type.name == 'Bagel (fresh baked)',
    );
    expect(
      (bagel.category, bagel.defaultExpiryDays, bagel.fridgeExpiryDays),
      ('Bakery', 2, null),
    );
  });
}
