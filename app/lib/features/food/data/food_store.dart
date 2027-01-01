import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/core/db/app_database.dart';
import 'package:app/features/food/domain/food_item.dart';

/// The food kept on this device, and the changes the backend hasn't got yet.
///
/// Every change is saved here first, so the app works the same offline. The
/// sync controller then sends the queued changes, oldest first, and folds the
/// backend's answers back in.
///
/// Each item says whose it is ([FoodItems.ownerId]), so every account that
/// signs in on this phone keeps its own food here, and a guest theirs.
class FoodStore {
  FoodStore(this._db);

  final AppDatabase _db;

  static const _seededKey = 'food_seeded';

  /// The account that signed in last, whose food is on show.
  static const _ownerKey = 'food_owner';

  /// Set while that account is signed out ([markSignedOut]).
  static const _signedOutKey = 'food_signed_out';

  /// The food on show.
  Future<List<FoodItem>> items() async {
    final shown = await _shown(_db.foodItems.ownerId);
    return [
      for (final row in await (_db.select(
        _db.foodItems,
      )..where((_) => shown)).get())
        _toItem(row),
    ];
  }

  Future<FoodItem?> item(String id) async {
    final row = await _row(id);
    return row == null ? null : _toItem(row);
  }

  Future<FoodItemRow?> _row(String id) => (_db.select(
    _db.foodItems,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Fills an empty store with [items] the first time the app runs, without
  /// queueing them for the backend.
  Future<void> seedOnce(List<FoodItem> items) => _db.transaction(() async {
    if (await _meta(_seededKey) != null) return;
    final ownerId = await _newFoodOwner();
    for (final item in items) {
      await _db
          .into(_db.foodItems)
          .insertOnConflictUpdate(_toRow(item, ownerId: Value(ownerId)));
    }
    await _setMeta(_seededKey, 'true');
  });

  /// Saves [item] and queues it for the backend.
  Future<void> save(FoodItem item, DateTime changedAt) =>
      _db.transaction(() async {
        final row = await _row(item.id);
        // Still whoever's it was: a guest may change the food of the account
        // that signed out, and that change is the account's.
        final ownerId = row != null ? row.ownerId : await _newFoodOwner();
        // Leaves onServer as it was.
        await _db
            .into(_db.foodItems)
            .insertOnConflictUpdate(_toRow(item, ownerId: Value(ownerId)));
        await _queue(item.id, ChangeKind.save, changedAt, ownerId);
      });

  /// Removes the item, and queues the removal if the backend has it or may
  /// be getting it: a queued save may already be on its way, and would bring
  /// the item back if its removal weren't sent after it. Removing an item the
  /// backend never got succeeds, so the removal is harmless otherwise.
  Future<void> delete(String id, DateTime changedAt) =>
      _db.transaction(() async {
        final row = await _row(id);
        final queued = await (_db.select(
          _db.pendingChanges,
        )..where((t) => t.itemId.equals(id))).getSingleOrNull();
        await (_db.delete(_db.foodItems)..where((t) => t.id.equals(id))).go();
        final ownerId = row != null ? row.ownerId : queued?.ownerId;
        if (ownerId == null) {
          // A guest's, which is never sent: there's nothing to tell.
          await (_db.delete(
            _db.pendingChanges,
          )..where((t) => t.itemId.equals(id))).go();
        } else if ((row?.onServer ?? false) || queued != null) {
          await _queue(id, ChangeKind.delete, changedAt, ownerId);
        }
      });

  Future<void> _queue(
    String itemId,
    ChangeKind kind,
    DateTime changedAt,
    String? ownerId,
  ) async {
    final queued = await (_db.select(
      _db.pendingChanges,
    )..where((t) => t.itemId.equals(itemId))).getSingleOrNull();
    // Saved to the second. Later than the queued change, which may be on its
    // way, so that its answer isn't taken for this one's.
    final at =
        queued == null || _seconds(changedAt) > _seconds(queued.changedAt)
        ? changedAt
        : queued.changedAt.add(const Duration(seconds: 1));
    await _db
        .into(_db.pendingChanges)
        .insert(
          PendingChangesCompanion.insert(
            itemId: itemId,
            kind: kind,
            changedAt: at,
            ownerId: Value(ownerId),
          ),
          // Keeps its place in the queue, with the latest state.
          onConflict: DoUpdate(
            (_) => PendingChangesCompanion(
              kind: Value(kind),
              changedAt: Value(at),
            ),
            target: [_db.pendingChanges.itemId],
          ),
        );
  }

  static int _seconds(DateTime time) => time.millisecondsSinceEpoch ~/ 1000;

  /// [userId]'s oldest change still to send.
  Future<PendingChange?> nextChange(String userId) =>
      (_db.select(_db.pendingChanges)
            ..where((t) => t.ownerId.equals(userId))
            ..orderBy([(t) => OrderingTerm(expression: t.seq)])
            ..limit(1))
          .getSingleOrNull();

  /// The changes to the food on show still to send.
  Future<int> pendingCount() async {
    final shown = await _shown(_db.pendingChanges.ownerId);
    final count = _db.pendingChanges.seq.count();
    final row =
        await (_db.selectOnly(_db.pendingChanges)
              ..addColumns([count])
              ..where(shown))
            .getSingle();
    return row.read(count) ?? 0;
  }

  /// The backend accepted [sent]. A save also returns the item as the backend
  /// now has it, which may be someone else's later change: that wins, unless
  /// the user changed the item again meanwhile.
  Future<void> completeChange(PendingChange sent, {FoodItem? serverItem}) =>
      _db.transaction(() async {
        final unchanged = await _removeIfUnchanged(sent);
        if (sent.kind == ChangeKind.delete) return;
        if (unchanged && serverItem != null) {
          await _db
              .into(_db.foodItems)
              .insertOnConflictUpdate(
                _toRow(
                  serverItem,
                  onServer: true,
                  ownerId: Value(sent.ownerId),
                ),
              );
        } else {
          await (_db.update(_db.foodItems)
                ..where((t) => t.id.equals(sent.itemId)))
              .write(const FoodItemsCompanion(onServer: Value(true)));
        }
      });

  /// The backend refused [sent] for good, so it's no longer sent. The next
  /// [applyServerItems] then puts back the backend's copy of the item, or
  /// removes it if the backend has none.
  Future<void> dropChange(PendingChange sent) => _removeIfUnchanged(sent);

  /// Removes [sent] from the queue unless the user changed the item again
  /// while it was on its way, and says whether it did.
  Future<bool> _removeIfUnchanged(PendingChange sent) async {
    final removed =
        await (_db.delete(_db.pendingChanges)..where(
              (t) =>
                  t.itemId.equals(sent.itemId) &
                  t.kind.equalsValue(sent.kind) &
                  t.changedAt.equals(sent.changedAt),
            ))
            .go();
    return removed > 0;
  }

  /// Takes the backend's list as the truth for every item of [userId]'s
  /// without a change still waiting to be sent, including removing those it
  /// no longer has.
  Future<void> applyServerItems(String userId, List<FoodItem> serverItems) =>
      _db.transaction(() async {
        final pending = {
          for (final change in await _db.select(_db.pendingChanges).get())
            change.itemId,
        };
        final serverIds = {for (final item in serverItems) item.id};
        await (_db.delete(_db.foodItems)..where(
              (t) =>
                  t.ownerId.equals(userId) &
                  t.id.isNotIn(serverIds) &
                  t.id.isNotIn(pending),
            ))
            .go();
        for (final item in serverItems) {
          if (pending.contains(item.id)) continue;
          await _db
              .into(_db.foodItems)
              .insertOnConflictUpdate(
                _toRow(item, onServer: true, ownerId: Value(userId)),
              );
        }
      });

  /// The account signs out. Its food stays on show for using the app as a
  /// guest, with what the guest adds.
  Future<void> markSignedOut() async {
    if (await _meta(_ownerKey) != null) await _setMeta(_signedOutKey, 'true');
  }

  /// How many items a guest added on this phone, which signing in as
  /// [userId] can add to that account. None when [userId] is still signed in,
  /// e.g. when the app starts again.
  Future<int> guestFoodFor(String userId) => _db.transaction(() async {
    if (await _stillSignedIn(userId)) return 0;
    return (await _guestItemIds()).length;
  });

  /// Makes [userId] the account whose food is on show, and says whether that
  /// changed what is.
  ///
  /// Each account's food stays on the phone, changes not uploaded yet
  /// included, so signing in as someone else never sends one account's food
  /// to another:
  /// * The account's food shows again when it signs in. It also stays on
  ///   show after it signs out, for using the app as a guest; what the guest
  ///   changes in it is that account's too.
  /// * Food a guest added ([guestFoodFor]) goes to [userId] with
  ///   [addGuestFood], and is uploaded by the next sync. Without, it stays the
  ///   guest's, and is offered again at the next sign-in.
  Future<bool> claimFor(String userId, {bool addGuestFood = true}) =>
      _db.transaction(() async {
        if (await _stillSignedIn(userId)) return false;
        final owner = await _meta(_ownerKey);
        final guestIds = await _guestItemIds();
        // Sample food a guest never changed goes either way, and the next
        // sync removes it, as it does for anyone.
        final guests = _db.update(_db.foodItems)
          ..where((t) => t.ownerId.isNull());
        if (!addGuestFood) guests.where((t) => t.id.isNotIn(guestIds));
        await guests.write(FoodItemsCompanion(ownerId: Value(userId)));
        if (addGuestFood) {
          await (_db.update(_db.pendingChanges)
                ..where((t) => t.ownerId.isNull()))
              .write(PendingChangesCompanion(ownerId: Value(userId)));
        }
        await _deleteMeta(_signedOutKey);
        await _setMeta(_ownerKey, userId);
        return (owner != null && owner != userId) ||
            (!addGuestFood && guestIds.isNotEmpty);
      });

  /// Whether [userId] is the owner and hasn't signed out since: nothing to
  /// decide.
  Future<bool> _stillSignedIn(String userId) async =>
      await _meta(_ownerKey) == userId && await _meta(_signedOutKey) == null;

  /// The items a guest added or changed. Sample food the guest never changed
  /// isn't theirs: it's never uploaded.
  Future<Set<String>> _guestItemIds() async => {
    for (final change in await (_db.select(
      _db.pendingChanges,
    )..where((t) => t.ownerId.isNull())).get())
      change.itemId,
  };

  /// Whose new food is: the signed-in account's, or a guest's.
  Future<String?> _newFoodOwner() async =>
      await _meta(_signedOutKey) == null ? _meta(_ownerKey) : null;

  /// Whether [ownerId] is of the food on show: the signed-in account's.
  /// After it signs out, a guest uses its food along with their own.
  Future<Expression<bool>> _shown(GeneratedColumn<String> ownerId) async {
    final owner = await _meta(_ownerKey);
    if (owner == null) return ownerId.isNull();
    if (await _meta(_signedOutKey) == null) return ownerId.equals(owner);
    return ownerId.equals(owner) | ownerId.isNull();
  }

  Future<String?> _meta(String key) async => (await (_db.select(
    _db.appMeta,
  )..where((t) => t.key.equals(key))).getSingleOrNull())?.value;

  Future<void> _deleteMeta(String key) =>
      (_db.delete(_db.appMeta)..where((t) => t.key.equals(key))).go();

  Future<void> _setMeta(String key, String value) => _db
      .into(_db.appMeta)
      .insertOnConflictUpdate(AppMetaCompanion.insert(key: key, value: value));

  static FoodItem _toItem(FoodItemRow row) => FoodItem(
    id: row.id,
    name: row.name,
    amount: row.amount,
    category: row.category,
    productCategory: row.productCategory,
    productType: row.productType,
    subcategory: row.subcategory,
    storage: row.storage,
    bestBefore: row.bestBefore,
    addedOn: row.addedOn,
    openedOn: row.openedOn,
    openedExpiresOn: row.openedExpiresOn,
  );

  static FoodItemsCompanion _toRow(
    FoodItem item, {
    bool? onServer,
    Value<String?> ownerId = const Value.absent(),
  }) => FoodItemsCompanion.insert(
    id: item.id,
    name: item.name,
    amount: item.amount,
    category: item.category,
    productCategory: item.productCategory,
    productType: item.productType,
    subcategory: Value(item.subcategory),
    storage: item.storage,
    bestBefore: item.bestBefore,
    addedOn: Value(item.addedOn),
    openedOn: Value(item.openedOn),
    openedExpiresOn: Value(item.openedExpiresOn),
    onServer: onServer == null ? const Value.absent() : Value(onServer),
    ownerId: ownerId,
  );
}

final foodStoreProvider = Provider<FoodStore>(
  (ref) => FoodStore(ref.watch(appDatabaseProvider)),
);
