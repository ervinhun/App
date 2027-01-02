import 'dart:convert';
import 'dart:io';

import 'package:app/core/db/app_database.dart';
import 'package:app/features/food/data/food_store.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../features/food/food_store_test.dart' show food;

void main() {
  final uuid = RegExp(r'^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$');
  const kept = '3f2504e0-4f89-41d3-9a0c-0305e82c3301';
  final at = DateTime(2026, 11, 15);
  late Directory folder;

  setUp(() async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    folder = await Directory.systemTemp.createTemp('fridgefriend');
  });

  tearDown(() => folder.delete(recursive: true));

  AppDatabase open() => AppDatabase(NativeDatabase(File('${folder.path}/db')));

  /// Opens a database as [version] left it: the food [write] saves, without
  /// owners, and the facts it returns.
  Future<AppDatabase> openFrom(
    int version,
    Future<Map<String, String>> Function(AppDatabase db) write,
  ) async {
    final before = open();
    for (final MapEntry(:key, :value) in (await write(before)).entries) {
      await before
          .into(before.appMeta)
          .insertOnConflictUpdate(
            AppMetaCompanion.insert(key: key, value: value),
          );
    }
    for (final column in ['added_on', 'fridge_id', 'owner_id', 'subcategory']) {
      await before.customStatement('ALTER TABLE food_items DROP $column');
    }
    for (final column in ['owner_id', 'fridge_id']) {
      await before.customStatement('ALTER TABLE pending_changes DROP $column');
    }
    await before.customStatement('DROP TABLE product_types');
    await before.customStatement('PRAGMA user_version = $version');
    await before.close();
    return open();
  }

  /// Takes the items with [ids] out of view, as JSON, as versions 1 and 2
  /// kept food not on show.
  Future<String> setAside(AppDatabase db, Set<String> ids) async {
    final rows = await (db.select(
      db.foodItems,
    )..where((t) => t.id.isIn(ids))).get();
    final changes =
        await (db.select(db.pendingChanges)
              ..where((t) => t.itemId.isIn(ids))
              ..orderBy([(t) => OrderingTerm(expression: t.seq)]))
            .get();
    await (db.delete(db.foodItems)..where((t) => t.id.isIn(ids))).go();
    await (db.delete(db.pendingChanges)..where((t) => t.itemId.isIn(ids))).go();
    return jsonEncode({
      'items': [for (final row in rows) row.toJson()],
      'changes': [for (final change in changes) change.toJson()],
    });
  }

  Future<List<String>> changesOf(AppDatabase db, String ownerId) async => [
    for (final change
        in await (db.select(db.pendingChanges)
              ..where((t) => t.ownerId.equals(ownerId))
              ..orderBy([(t) => OrderingTerm(expression: t.seq)]))
            .get())
      change.itemId,
  ];

  test("version 1's sample food gets ids the backend can store", () async {
    final db = await openFrom(1, (db) async {
      final store = FoodStore(db);
      // Account A's food, changed and set aside, then B's.
      await store.save(food('milk', name: "A's"), at);
      final aside = await setAside(db, {'milk'});
      await store.seedOnce([food('eggs', name: 'milk')]);
      await store.save(food('milk', name: "B's"), at);
      await store.save(food(kept), at);
      return {
        'food_owner': 'B',
        'food_set_aside:A': aside,
        'food_signed_out_items': jsonEncode(['eggs', 'milk', kept]),
      };
    });
    addTearDown(db.close);

    final store = FoodStore(db);
    final items = {for (final item in await store.items()) item.name: item.id};
    expect(items.keys, {'milk', "B's", 'Milk'});
    expect(items.values, everyElement(matches(uuid)));
    expect(items['Milk'], kept);
    expect(await changesOf(db, 'B'), [items["B's"], kept]);
    // Still known as B's, not a guest's.
    expect(await store.guestFoodFor('B'), 0);

    await store.claimFor('A');
    final own = (await store.items()).single;
    expect(own.name, "A's");
    expect(own.id, matches(uuid));
    expect(own.id, isNot(items["B's"]));
    expect((await store.nextChange('A'))!.itemId, own.id);
  });

  test("version 2's food kept out of view gets its owners", () async {
    final db = await openFrom(2, (db) async {
      final store = FoodStore(db);
      await store.save(food('x', name: "Ben's"), at);
      final ben = await setAside(db, {'x'});
      await store.save(food('g', name: 'Kept by a guest'), at);
      final guest = await setAside(db, {'g'});
      // Anna's, then as a guest after she signed out: one of hers changed,
      // one added, and one of hers removed before.
      await store.save(food('a', name: "Anna's, opened as a guest"), at);
      await (db.update(db.foodItems)..where((t) => t.id.equals('a'))).write(
        const FoodItemsCompanion(onServer: Value(true)),
      );
      await store.save(food('b', name: "Anna's"), at);
      await store.save(food('c', name: 'Added as a guest'), at);
      await db
          .into(db.pendingChanges)
          .insert(
            PendingChangesCompanion.insert(
              itemId: 'd',
              kind: ChangeKind.delete,
              changedAt: at,
            ),
          );
      return {
        'food_owner': 'anna',
        'food_signed_out_items': jsonEncode(['a', 'b']),
        'food_set_aside:ben': ben,
        'food_kept_by_guest': guest,
      };
    });
    addTearDown(db.close);

    final store = FoodStore(db);
    expect(
      {for (final item in await store.items()) item.id},
      {'a', 'b', 'c', 'g'},
    );
    expect(await changesOf(db, 'anna'), ['a', 'b', 'd']);
    expect(
      {for (final meta in await db.select(db.appMeta).get()) meta.key},
      {'food_owner', 'food_signed_out'},
    );
    expect(await store.guestFoodFor('ben'), 2);

    expect(await store.claimFor('ben', addGuestFood: false), isTrue);
    expect([for (final item in await store.items()) item.id], ['x']);
    expect((await store.nextChange('ben'))!.itemId, 'x');
    expect(await store.guestFoodFor('anna'), 2);
  });
}
