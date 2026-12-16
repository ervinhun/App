import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:app/core/router/add_food_requests.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/router/expiring_requests.dart';
import 'package:app/core/sync/sync_controller.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/core/widgets/loading_screen.dart';
import 'package:app/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:app/features/dashboard/presentation/widgets/food_filters.dart';
import 'package:app/features/dashboard/presentation/widgets/offline_banner.dart';
import 'package:app/features/dashboard/presentation/widgets/swipe_hint_banner.dart';
import 'package:app/features/dashboard/presentation/widgets/swipeable_food_card.dart';
import 'package:app/features/food/data/food_items_controller.dart';
import 'package:app/features/food/domain/food_item.dart';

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

  FoodItemsController get _food => ref.read(foodItemsProvider.notifier);

  // Until these features exist, their buttons say so instead of doing nothing.
  void _notYet(String feature) =>
      _showSnackBar(Text('$feature is coming soon.'));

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
    action: SnackBarAction(label: 'Undo', onPressed: undo),
  );

  void _markOpened(FoodItem item, DateTime today) {
    final before = _food.markOpened(item.id, today);
    final eatBy = ref
        .read(foodItemsProvider)
        .requireValue
        .firstWhere((i) => i.id == item.id)
        .expiresOn;
    _showUndo(
      '${item.name} opened · eat by ${DateFormat('d MMM').format(eatBy)}',
      () => _food.replace(before),
    );
  }

  Future<void> _addManually() async {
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
    _showUndo('${item.name} added', () => _food.remove(item.id));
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
    _showUndo('${item.name} removed', () => _food.restore(removed, index));
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final food = ref.watch(foodItemsProvider);
    final showSwipeHint = ref.watch(swipeHintProvider).value ?? false;
    // From the Add button in the navigation bar.
    ref.listen(addFoodRequestsProvider, (_, _) => _addManually());
    // From tapping an expiry reminder.
    ref.listen(expiringRequestsProvider, (_, _) => _showExpiring());
    ref.listen(foodItemsProvider, (_, next) {
      if (_expiringAsked && next.hasValue) _showExpiring();
    });
    ref.listen(syncControllerProvider, (previous, next) {
      if (next.rejected > (previous?.rejected ?? 0)) {
        _showSnackBar(
          const Text(
            "Some changes couldn't be saved: someone else removed that food, "
            'or you can no longer change this fridge.',
          ),
        );
      }
      if (next.failed && !(previous?.failed ?? false)) {
        _showSnackBar(
          const Text(
            "Couldn't refresh your food. What's on this phone is kept, and "
            "it's tried again later.",
          ),
        );
      }
    });

    // Until the food on the phone has been read, rather than an empty list.
    // In the same messenger, so messages from meanwhile still show.
    if (!food.hasValue && !food.hasError) {
      return ScaffoldMessenger(key: _messenger, child: const LoadingScreen());
    }
    final items = food.value ?? const <FoodItem>[];

    final inStorage = [
      for (final item in items)
        if (item.storage == _storage) item,
    ];
    final query = _query.trim().toLowerCase();
    final visible = [
      for (final item in inStorage)
        if ((_category == null || item.productCategory == _category) &&
            item.name.toLowerCase().contains(query))
          item,
    ]..sort(_order.compare);
    // Split by urgency only when sorted soonest first; otherwise one list.
    final byExpiry = _order == defaultFoodOrder;
    final soon = [
      for (final item in visible)
        if (byExpiry && item.urgency(today) == ExpiryUrgency.soon) item,
    ];
    final later = [
      for (final item in visible)
        if (!byExpiry || item.urgency(today) != ExpiryUrgency.soon) item,
    ];

    // Nudge the top card once, while the user hasn't swiped yet.
    String? peekId;
    if (showSwipeHint && !_peeked && visible.isNotEmpty) {
      peekId = (soon.isNotEmpty ? soon : later).first.id;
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
        backgroundColor: AppColors.canvas,
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: SafeArea(
            bottom: false,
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
                  fridgeName: 'Home',
                  hasUnread: true,
                  onSwitchFridge: () => _notYet('Switching fridges'),
                  onNotifications: () => _notYet('Notifications'),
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
                    onClose: () => ref.read(swipeHintProvider.notifier).done(),
                  ),
                  const SizedBox(height: 8),
                ],
                if (visible.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      inStorage.isEmpty
                          ? 'Nothing in here yet.'
                          : 'No food matches.',
                      textAlign: TextAlign.center,
                      style: AppText.nunito(
                        14,
                        FontWeight.w600,
                        AppColors.textSecondary,
                      ),
                    ),
                  ),
                for (final (i, group) in [
                  soon,
                  later,
                ].where((g) => g.isNotEmpty).indexed) ...[
                  if (i > 0) const SizedBox(height: 18),
                  _FoodGroup(
                    items: group,
                    today: today,
                    view: _view,
                    peekId: peekId,
                    onOpened: (item) => _markOpened(item, today),
                    onRemoved: _remove,
                    onSwiped: () => ref.read(swipeHintProvider.notifier).done(),
                  ),
                ],
              ],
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
    required this.view,
    required this.peekId,
    required this.onOpened,
    required this.onRemoved,
    required this.onSwiped,
  });

  final List<FoodItem> items;
  final DateTime today;
  final FoodView view;

  /// The card that nudges to teach swiping, if any.
  final String? peekId;
  final ValueChanged<FoodItem> onOpened;
  final ValueChanged<FoodItem> onRemoved;
  final VoidCallback onSwiped;

  @override
  Widget build(BuildContext context) {
    Widget card(FoodItem item) => SwipeableFoodCard(
      key: ValueKey(item.id),
      item: item,
      today: today,
      compact: view == FoodView.grid,
      peek: item.id == peekId,
      onOpened: () => onOpened(item),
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
