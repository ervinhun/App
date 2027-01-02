import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/core/utils/ids.dart';
import 'package:app/features/food/domain/food_item.dart';

part 'app_database.g.dart';

/// The food on this device: what the dashboard shows, online or not.
@DataClassName('FoodItemRow')
class FoodItems extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get amount => text()();
  TextColumn get category => textEnum<FoodCategory>()();
  TextColumn get productCategory => text()();
  TextColumn get productType => text()();
  TextColumn get subcategory => text().nullable()();
  TextColumn get storage => textEnum<StorageLocation>()();
  DateTimeColumn get bestBefore => dateTime()();
  DateTimeColumn get openedOn => dateTime().nullable()();
  DateTimeColumn get openedExpiresOn => dateTime().nullable()();
  DateTimeColumn get addedOn => dateTime().nullable()();

  /// The fridge the item is in. Not filled in yet: the sync keeps one fridge
  /// in step (`selectedFridgeProvider`).
  TextColumn get fridgeId => text().nullable()();

  /// The account whose food this is, or null for a guest's: added without an
  /// account, and kept on the phone until one takes it.
  TextColumn get ownerId => text().nullable()();

  /// Whether the backend has this item, so removing it needs a request.
  BoolColumn get onServer => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

enum ChangeKind { save, delete }

/// Local changes the backend hasn't got yet, oldest first. At most one per
/// item: a later change to the same item replaces it, as only the item's
/// latest state matters.
class PendingChanges extends Table {
  IntColumn get seq => integer().autoIncrement()();
  TextColumn get itemId => text().unique()();
  TextColumn get kind => textEnum<ChangeKind>()();

  /// When the user made the change, which decides who wins when someone else
  /// changed the same item meanwhile.
  DateTimeColumn get changedAt => dateTime()();

  /// Whose change it is, as a removed item has no row to say: only that
  /// account's sync sends it, and never a guest's ([FoodItems.ownerId]).
  TextColumn get ownerId => text().nullable()();

  /// The fridge to send it to ([FoodItems.fridgeId]). Not filled in yet.
  TextColumn get fridgeId => text().nullable()();
}

/// The product catalogue, by category: the one bundled with the app until the
/// backend's has been fetched, then the backend's (see `ProductTypeStore`).
@DataClassName('ProductTypeRow')
class ProductTypes extends Table {
  /// The backend's id; null in the bundled catalogue, as the backend makes its
  /// own.
  TextColumn get id => text().nullable()();
  TextColumn get category => text()();
  TextColumn get name => text()();
  IntColumn get defaultExpiryDays => integer()();
  IntColumn get pantryExpiryDays => integer().nullable()();
  IntColumn get fridgeExpiryDays => integer().nullable()();
  IntColumn get freezerExpiryDays => integer().nullable()();
}

/// Small facts about this device's data, such as whether it was seeded.
class AppMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(tables: [FoodItems, PendingChanges, ProductTypes, AppMeta])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'fridgefriend'));

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, _) => transaction(() async {
      if (from < 3) {
        await m.addColumn(foodItems, foodItems.addedOn);
        await m.addColumn(foodItems, foodItems.fridgeId);
        await m.addColumn(foodItems, foodItems.ownerId);
        await m.addColumn(pendingChanges, pendingChanges.ownerId);
        await m.addColumn(pendingChanges, pendingChanges.fridgeId);
      }
      if (from < 2) await _giveSampleFoodUuids();
      if (from < 3) await _giveFoodOwners();
      if (from < 4) await m.createTable(productTypes);
      if (from < 5) await m.addColumn(foodItems, foodItems.subcategory);
    }),
  );

  /// Version 1's sample food had ids such as "milk", which the backend can't
  /// store once the user changes it.
  Future<void> _giveSampleFoodUuids() async {
    final shown = <String, String>{};
    for (final row in await select(foodItems).get()) {
      await (update(foodItems)..where((t) => t.id.equals(row.id))).write(
        FoodItemsCompanion(id: Value(_uuidFor(row.id, shown))),
      );
    }
    for (final change in await select(pendingChanges).get()) {
      await (update(
        pendingChanges,
      )..where((t) => t.seq.equals(change.seq))).write(
        PendingChangesCompanion(itemId: Value(_uuidFor(change.itemId, shown))),
      );
    }
    for (final meta in await select(appMeta).get()) {
      final renamed = switch (meta.value) {
        // The items on the phone at sign-out, see FoodStore.
        final value when value.startsWith('[') => [
          for (final id in jsonDecode(value) as List<dynamic>)
            _uuidFor(id as String, shown),
        ],
        // Food kept out of view, each with ids of its own: it may be another
        // account's.
        final value when value.startsWith('{') => _renameKept(
          jsonDecode(value) as Map<String, dynamic>,
        ),
        _ => null,
      };
      if (renamed == null) continue;
      await into(appMeta)
          .insertOnConflictUpdate(meta.copyWith(value: jsonEncode(renamed)));
    }
  }

  /// Version 2 kept each account's food out of view as JSON in [appMeta],
  /// and told a guest's food apart by the items on the phone at sign-out.
  /// Now each item says whose it is; see `FoodStore` for the keys left.
  Future<void> _giveFoodOwners() async {
    final metas = {
      for (final meta in await select(appMeta).get()) meta.key: meta.value,
    };
    final owner = metas['food_owner'];
    if (owner != null) {
      final signedOut = metas['food_signed_out_items'];
      final accounts = signedOut == null
          ? null
          : {...(jsonDecode(signedOut) as List<dynamic>).cast<String>()};
      // Added or changed since the account signed out, and not its food.
      final guests = {
        if (accounts != null)
          for (final change in await (select(
            pendingChanges,
          )..where((t) => t.kind.equalsValue(ChangeKind.save))).get())
            if (!accounts.contains(change.itemId)) change.itemId,
      };
      await (update(foodItems)..where((t) => t.id.isNotIn(guests))).write(
        FoodItemsCompanion(ownerId: Value(owner)),
      );
      await (update(pendingChanges)..where((t) => t.itemId.isNotIn(guests)))
          .write(PendingChangesCompanion(ownerId: Value(owner)));
      if (accounts != null) {
        await into(appMeta).insertOnConflictUpdate(
          AppMetaCompanion.insert(key: 'food_signed_out', value: 'true'),
        );
      }
    }
    for (final MapEntry(:key, :value) in metas.entries) {
      final String? keptFor;
      if (key == 'food_kept_by_guest') {
        keptFor = null;
      } else if (key.startsWith('food_set_aside:')) {
        keptFor = key.substring('food_set_aside:'.length);
      } else {
        continue;
      }
      final kept = jsonDecode(value) as Map<String, dynamic>;
      for (final row in kept['items'] as List<dynamic>) {
        await into(foodItems).insert(
          FoodItemRow.fromJson(row as Map<String, dynamic>)
              .copyWith(ownerId: Value(keptFor)),
          mode: InsertMode.insertOrIgnore,
        );
      }
      // In the order given, after the food on show: each account's changes
      // keep their order.
      for (final json in kept['changes'] as List<dynamic>) {
        final change = PendingChange.fromJson(json as Map<String, dynamic>);
        await into(pendingChanges).insert(
          PendingChangesCompanion.insert(
            itemId: change.itemId,
            kind: change.kind,
            changedAt: change.changedAt,
            ownerId: Value(keptFor),
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    }
    await (delete(appMeta)..where(
          (t) =>
              t.key.isIn(['food_signed_out_items', 'food_kept_by_guest']) |
              t.key.like('food_set_aside:%'),
        ))
        .go();
  }

  static Map<String, dynamic> _renameKept(Map<String, dynamic> kept) {
    final ids = <String, String>{};
    List<Map<String, dynamic>> rename(Object? rows, String key) => [
      for (final row in (rows as List<dynamic>).cast<Map<String, dynamic>>())
        {...row, key: _uuidFor(row[key] as String, ids)},
    ];
    return {
      'items': rename(kept['items'], 'id'),
      'changes': rename(kept['changes'], 'itemId'),
    };
  }

  static String _uuidFor(String id, Map<String, String> ids) =>
      _uuid.hasMatch(id) ? id : ids.putIfAbsent(id, newId);

  static final _uuid = RegExp(
    r'^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$',
    caseSensitive: false,
  );
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
