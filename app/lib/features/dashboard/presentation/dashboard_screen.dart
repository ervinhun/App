import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:app/core/router/add_food_requests.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/router/expiring_requests.dart';
import 'package:app/core/sync/sync_controller.dart';
import 'package:app/core/theme/app_palette.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/core/widgets/loading_screen.dart';
import 'package:app/features/auth/presentation/auth_controller.dart';
import 'package:app/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:app/features/dashboard/presentation/widgets/food_details_sheet.dart';
import 'package:app/features/dashboard/presentation/widgets/food_filters.dart';
import 'package:app/features/dashboard/presentation/widgets/offline_banner.dart';
import 'package:app/features/dashboard/presentation/widgets/swipe_hint_banner.dart';
import 'package:app/features/dashboard/presentation/widgets/swipeable_food_card.dart';
import 'package:app/features/food/data/food_items_controller.dart';
import 'package:app/features/food/data/items_remote.dart';
import 'package:app/features/food/data/product_catalog_api.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/fridges/data/fridge_spaces_controller.dart';
import 'package:app/features/fridges/domain/fridge_space.dart';
import 'package:app/features/fridges/presentation/fridge_space_sheets.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/l10n/product_names.dart';

/// The "My food" tab: what's in the current fridge, soonest to expire first.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  String _query = '';

  /// The product category shown; null for all of them.
  String? _category;
  FoodOrder _order = defaultFoodOrder;
  StorageLocation _storage = StorageLocation.fridge;
  FoodView _view = FoodView.list;

  /// Whether the top card has already nudged to teach swiping, this session.
  bool _peeked = false;

  /// Set when a reminder is tapped before the food has been read.
  bool _expiringAsked = false;

  // Redraws every minute, so "days left" is right after midnight too.
  late final Timer _clock;

  @override
  void initState() {
    super.initState();
    _clock = Timer.periodic(const Duration(minutes: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _clock.cancel();
    super.dispose();
  }

  FoodItemsController get _food => ref.read(foodItemsProvider.notifier);

  /// The fridge space shown. Null for a guest, and while the spaces haven't
  /// loaded, e.g. offline: then it's the food on the phone, in all storages.
  FridgeSpace? get _space => ref.read(authControllerProvider).value == null
      ? null
      : ref.read(fridgeSpacesProvider).value?.current;

  // Until these features exist, their buttons say so instead of doing nothing.
  void _notYet(String feature) =>
      _showSnackBar(Text(context.l10n.dashboardComingSoon(feature)));

  /// The Dashboard's own messenger, so messages float above the navigation
  /// bar rather than under it.
  final _messenger = GlobalKey<ScaffoldMessengerState>();

  void _showSnackBar(Widget content, {SnackBarAction? action}) {
    // This Scaffold keeps floating messages clear of the safe area only. The
    // shell gives the navigation bar's height as bottom padding, safe area
    // included, so lift them by the rest.
    final media = MediaQuery.of(context);
    final bar = media.padding.bottom - media.viewPadding.bottom;
    _messenger.currentState!
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: content,
          action: action,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.fromLTRB(15, 5, 15, 10 + math.max(0, bar)),
          persist: false,
          duration: const Duration(seconds: 5),
        ),
      );
  }

  void _showUndo(String message, VoidCallback undo) => _showSnackBar(
    Text(message),
    action: SnackBarAction(label: context.l10n.commonUndo, onPressed: undo),
  );

  void _markOpened(FoodItem item, DateTime today) {
    final before = _food.markOpened(item.id, today);
    final eatBy = ref
        .read(foodItemsProvider)
        .requireValue
        .firstWhere((i) => i.id == item.id)
        .expiresOn;
    _showUndo(
      context.l10n.dashboardOpenedUndo(context.foodName(item), eatBy),
      () => _food.replace(before),
    );
  }

  Future<void> _addManually() async {
    if (_space case final space? when !space.canPut || space.storages.isEmpty) {
      return _showSnackBar(Text(context.l10n.dashboardCantAddTo(space.name)));
    }
    final item = await context.push<FoodItem>(
      Uri(
        path: Routes.addFood,
        queryParameters: {'storage': _storage.name},
      ).toString(),
    );
    if (item == null || !mounted) return;
    // Show where it went, even if a filter would have hidden it.
    setState(() {
      _storage = item.storage;
      _category = null;
    });
    _showUndo(
      context.l10n.dashboardAddedUndo(context.foodName(item)),
      () => _food.remove(item.id),
    );
  }

  Future<void> _pickFilter(Map<String, int> counts) async {
    final choice = await showFoodFilterSheet(
      context,
      order: _order,
      category: _category,
      counts: counts,
      // At once, behind the sheet.
      onOrderChanged: (order) {
        if (mounted) setState(() => _order = order);
      },
      onReset: () {
        if (!mounted) return;
        setState(() {
          _order = defaultFoodOrder;
          _category = null;
        });
      },
    );
    if (choice case (:final category) when mounted) {
      setState(() => _category = category);
    }
  }

  /// From a tapped reminder: the storage with the soonest food, sorted
  /// soonest first, in every category. Waits for the food if it isn't read yet.
  void _showExpiring() {
    final items = ref.read(foodItemsProvider).value;
    _expiringAsked = items == null;
    if (items == null) return;
    final soonest = items.isEmpty
        ? null
        : items.reduce((a, b) => b.expiresOn.isBefore(a.expiresOn) ? b : a);
    setState(() {
      if (soonest != null) _storage = soonest.storage;
      _category = null;
      _order = defaultFoodOrder;
    });
  }

  void _remove(FoodItem item) {
    final (removed, index) = _food.remove(item.id);
    _showUndo(
      context.l10n.dashboardRemovedUndo(context.foodName(item)),
      () => _food.restore(removed, index),
    );
  }

  Future<void> _details(FoodItem item, DateTime today) {
    // How long its kind of food keeps in each storage, from today. It can only
    // be moved where that is known.
    final type = (ref.read(productTypesProvider).value ?? const [])
        .where(
          (t) =>
              t.name == item.productType && t.category == item.productCategory,
        )
        .firstOrNull;
    return showFoodDetails(
      context,
      item: item,
      today: today,
      moveTo: [
        for (final s in _space?.storages ?? StorageLocation.values)
          if (s != item.storage && type?.expiryDaysIn(s) != null) s,
      ],
      onOpened: item.canBeOpened ? () => _markOpened(item, today) : null,
      onEdited: () => _edit(item),
      onMoved: (to) {
        final days = type!.expiryDaysIn(to)!;
        _food.replace(
          item.movedTo(
            to,
            keepsUntil: DateTime(today.year, today.month, today.day + days),
          ),
        );
        _showUndo(
          context.l10n.dashboardMovedUndo(
            context.foodName(item),
            context.l10n.storage(to.name),
          ),
          () => _food.replace(item),
        );
      },
      onRemoved: () => _remove(item),
    );
  }

  Future<void> _edit(FoodItem item) async {
    final changed = await context.push<FoodItem>(Routes.addFood, extra: item);
    if (changed == null || !mounted) return;
    setState(() => _storage = changed.storage);
    _showUndo(
      context.l10n.dashboardEditedUndo(changed.name),
      () => _food.replace(item),
    );
  }

  void _removeAll(List<FoodItem> items) {
    final removed = [for (final item in items) _food.remove(item.id)];
    _showUndo(context.l10n.dashboardRemovedCount(items.length), () {
      // Last out, first back, so each goes back where it was.
      for (final (item, index) in removed.reversed) {
        _food.restore(item, index);
      }
    });
  }

  Future<void> _switchSpace() async {
    if (ref.read(authControllerProvider).value == null) {
      return _showSnackBar(Text(context.l10n.dashboardSignInForSpaces));
    }
    if (!ref.read(fridgeSpacesProvider).hasValue) {
      ref.invalidate(fridgeSpacesProvider);
      return _showSnackBar(Text(context.l10n.dashboardSpacesFailed));
    }
    _messenger.currentState?.hideCurrentSnackBar(); // Its Undo is for this one.
    final added = await showFridgeSpaceSwitcher(context);
    if (added != null && mounted) {
      _showSnackBar(Text(context.l10n.dashboardSwitchedTo(added.name)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final food = ref.watch(foodItemsProvider);
    final showSwipeHint = ref.watch(swipeHintProvider).value ?? false;
    // Kept loaded, for where tapped food can be moved.
    ref.watch(productTypesProvider);
    final signedIn = ref.watch(authControllerProvider).value != null;
    final spaces = signedIn ? ref.watch(fridgeSpacesProvider).value : null;
    final space = spaces?.current;
    if (signedIn) {
      // Another space, or the spaces just loaded: its food comes from the
      // backend.
      ref.listen(selectedFridgeProvider, (previous, next) {
        if (next != null && next != previous) {
          unawaited(ref.read(syncControllerProvider.notifier).syncNow());
        }
      });
    }
    // From the Add button in the navigation bar.
    ref.listen(addFoodRequestsProvider, (_, _) => _addManually());
    // From tapping an expiry reminder.
    ref.listen(expiringRequestsProvider, (_, _) => _showExpiring());
    ref.listen(foodItemsProvider, (_, next) {
      if (_expiringAsked && next.hasValue) _showExpiring();
    });
    ref.listen(syncControllerProvider, (previous, next) {
      if (next.rejected > (previous?.rejected ?? 0)) {
        _showSnackBar(Text(context.l10n.dashboardSyncRejected));
      }
      if (next.failed && !(previous?.failed ?? false)) {
        _showSnackBar(Text(context.l10n.dashboardSyncFailed));
      }
    });

    // Signed in without any: make or join one first.
    if (spaces != null && spaces.all.isEmpty) return const NoFridgeSpace();
    // Until the food on the phone has been read, rather than an empty list.
    // In the same messenger, so messages from meanwhile still show.
    if (!food.hasValue && !food.hasError) {
      return ScaffoldMessenger(key: _messenger, child: const LoadingScreen());
    }
    final items = food.value ?? const <FoodItem>[];
    final l10n = context.l10n;
    final storages = space?.storages ?? StorageLocation.values;
    if (!storages.contains(_storage) && storages.isNotEmpty) {
      _storage = storages.first;
    }
    final thresholds = space == null
        ? defaultThresholds
        : ref.watch(expiryThresholdsProvider(space.id)).value ??
              defaultThresholds;
    final canPut = space?.canPut ?? true;

    final inStorage = [
      for (final item in items)
        if (item.storage == _storage) item,
    ];
    final query = _query.trim().toLowerCase();
    final visible = [
      for (final item in inStorage)
        if ((_category == null || item.productCategory == _category) &&
            '${item.name}\n${context.foodName(item)}\n${item.productType}\n'
                    '${context.typeName(item.productCategory, item.productType)}\n'
                    '${item.subcategory ?? ''}'
                .toLowerCase()
                .contains(query))
          item,
    ]..sort(_order.compare);
    // In sections only when sorted soonest first; otherwise one list. "First
    // dibs" is within the space's expiry warning, as its notifications.
    final byExpiry = _order == defaultFoodOrder;
    final expired = [...visible.where((i) => i.isExpired(today))];
    final groups = byExpiry
        ? [
            (l10n.foodExpired, expired),
            (
              l10n.dashboardFirstDibs,
              [
                for (final item in visible)
                  if (!item.isExpired(today) &&
                      item.urgency(today, thresholds) != ExpiryUrgency.later)
                    item,
              ],
            ),
            (
              l10n.dashboardFineForAWhile,
              [
                for (final item in visible)
                  if (item.urgency(today, thresholds) == ExpiryUrgency.later)
                    item,
              ],
            ),
          ]
        : [(null, visible)];

    // Nudge the top card once, while the user hasn't swiped yet.
    String? peekId;
    if (showSwipeHint && !_peeked && visible.isNotEmpty) {
      peekId = visible.first.id;
      _peeked = true;
    }

    final categoryCounts = <String, int>{};
    for (final item in inStorage) {
      categoryCounts.update(
        item.productCategory,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }

    return ScaffoldMessenger(
      key: _messenger,
      child: Scaffold(
        backgroundColor: context.palette.canvas,
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: Theme.of(context).brightness == Brightness.dark
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark,
          child: SafeArea(
            bottom: false,
            // Pulling down fetches what others changed in the fridge space.
            child: RefreshIndicator(
              onRefresh: ref.read(syncControllerProvider.notifier).syncNow,
              child: ListView(
                // The list scrolls on under the floating navigation bar, whose
                // height the shell adds to the bottom padding.
                padding: EdgeInsets.fromLTRB(
                  22,
                  10,
                  22,
                  20 + MediaQuery.paddingOf(context).bottom,
                ),
                children: [
                  const OfflineBanner(),
                  DashboardHeader(
                    fridgeName: space?.name ?? l10n.navMyFood,
                    hasUnread: false, // No notifications exist yet.
                    onSwitchFridge: _switchSpace,
                    onNotifications: () =>
                        _notYet(l10n.dashboardFeatureNotifications),
                  ),
                  const SizedBox(height: 18),
                  FoodSearchField(
                    onChanged: (value) => setState(() => _query = value),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    spacing: 6,
                    children: [
                      Expanded(
                        child: StorageTabs(
                          storages: storages,
                          labelFor: space?.labelFor,
                          selected: _storage,
                          counts: {
                            for (final location in StorageLocation.values)
                              location: items
                                  .where((i) => i.storage == location)
                                  .length,
                          },
                          onSelected: (storage) =>
                              setState(() => _storage = storage),
                        ),
                      ),
                      ViewToggle(
                        view: _view,
                        onChanged: (view) => setState(() => _view = view),
                      ),
                      FiltersButton(
                        active: _category != null || _order != defaultFoodOrder,
                        onTap: () => _pickFilter(categoryCounts),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  if (showSwipeHint && visible.isNotEmpty) ...[
                    SwipeHintBanner(
                      onClose: () =>
                          ref.read(swipeHintProvider.notifier).done(),
                    ),
                    const SizedBox(height: 8),
                  ],
                  if (visible.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Text(
                        inStorage.isEmpty
                            ? l10n.dashboardEmptyStorage
                            : l10n.dashboardNoMatches,
                        textAlign: TextAlign.center,
                        style: AppText.nunito(
                          14,
                          FontWeight.w600,
                          context.palette.textSecondary,
                        ),
                      ),
                    ),
                  for (final (i, (title, group))
                      in groups.where((g) => g.$2.isNotEmpty).indexed) ...[
                    if (i > 0) const SizedBox(height: 18),
                    if (title != null) ...[
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: AppText.nunito(
                                20,
                                FontWeight.w800,
                                Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                          ),
                          // The Expired list itself: a title could read the
                          // same as another in some language.
                          if (identical(group, expired) && canPut)
                            TextButton(
                              onPressed: () => _removeAll(expired),
                              child: Text(l10n.dashboardRemoveAll),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                    _FoodGroup(
                      items: group,
                      today: today,
                      thresholds: thresholds,
                      view: _view,
                      peekId: peekId,
                      onOpened: (item) => _markOpened(item, today),
                      onTapped: (item) => _details(item, today),
                      onRemoved: _remove,
                      onSwiped: () =>
                          ref.read(swipeHintProvider.notifier).done(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FoodGroup extends StatelessWidget {
  const _FoodGroup({
    required this.items,
    required this.today,
    required this.thresholds,
    required this.view,
    required this.peekId,
    required this.onOpened,
    required this.onTapped,
    required this.onRemoved,
    required this.onSwiped,
  });

  final List<FoodItem> items;
  final DateTime today;
  final ExpiryThresholds thresholds;
  final FoodView view;

  /// The card that nudges to teach swiping, if any.
  final String? peekId;
  final ValueChanged<FoodItem> onOpened;
  final ValueChanged<FoodItem> onTapped;
  final ValueChanged<FoodItem> onRemoved;
  final VoidCallback onSwiped;

  @override
  Widget build(BuildContext context) {
    Widget card(FoodItem item) => SwipeableFoodCard(
      key: ValueKey(item.id),
      item: item,
      today: today,
      thresholds: thresholds,
      compact: view == FoodView.grid,
      peek: item.id == peekId,
      onOpened: () => onOpened(item),
      onTap: () => onTapped(item),
      onRemoved: () => onRemoved(item),
      onSwiped: onSwiped,
    );

    if (view == FoodView.list) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [for (final item in items) card(item)],
      );
    }
    return Column(
      spacing: 8,
      children: [
        for (var i = 0; i < items.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                Expanded(child: card(items[i])),
                Expanded(
                  child: i + 1 < items.length
                      ? card(items[i + 1])
                      : const SizedBox(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
