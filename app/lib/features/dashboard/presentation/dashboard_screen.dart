import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/featureflags/feature_flags.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/features/auth/presentation/auth_controller.dart';
import 'package:app/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:app/features/dashboard/presentation/widgets/food_filters.dart';
import 'package:app/features/dashboard/presentation/widgets/swipe_hint_banner.dart';
import 'package:app/features/dashboard/presentation/widgets/swipeable_food_card.dart';
import 'package:app/features/food/data/food_items_controller.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/scanning/domain/scanned_product.dart';

/// The "My food" tab: what's in the current fridge, soonest to expire first.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key, this.initialFilter});

  /// The filter to start on, and to switch to when it changes.
  final FoodFilter? initialFilter;

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  String _query = '';
  late FoodFilter _filter = widget.initialFilter ?? FoodFilter.all;
  StorageLocation _storage = StorageLocation.fridge;
  FoodView _view = FoodView.list;

  /// Whether the top card has already nudged to teach swiping, this session.
  bool _peeked = false;
  bool _scanOpen = false;

  @override
  void didUpdateWidget(DashboardScreen old) {
    super.didUpdateWidget(old);
    final filter = widget.initialFilter;
    if (filter != null && filter != old.initialFilter) _filter = filter;
  }

  FoodItemsController get _food => ref.read(foodItemsProvider.notifier);

  // Until these features exist, their buttons say so instead of doing nothing.
  void _notYet(String feature) =>
      _showSnackBar(Text('$feature is coming soon.'));

  /// The Dashboard's own messenger, so messages show above the sticky add
  /// buttons rather than over them.
  final _messenger = GlobalKey<ScaffoldMessengerState>();

  void _showSnackBar(Widget content, {SnackBarAction? action}) {
    _messenger.currentState!
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: content,
          action: action,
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
        .firstWhere((i) => i.id == item.id)
        .expiresOn;
    _showUndo(
      '${item.name} opened · eat by ${DateFormat('d MMM').format(eatBy)}',
      () => _food.replace(before),
    );
  }

  /// Long press on the add button: scan first, then add what was found.
  Future<void> _scanAndAdd() async {
    // A second long press must not stack two scan screens on one camera.
    if (_scanOpen) return;
    _scanOpen = true;
    final product = await context
        .push<ScannedProduct>(Routes.scan)
        .whenComplete(() => _scanOpen = false);
    if (product == null || !mounted) return;
    await _addManually(product);
  }

  Future<void> _addManually([ScannedProduct? scanned]) async {
    final item = await context.push<FoodItem>(
      Uri(
        path: Routes.addFood,
        queryParameters: {'storage': _storage.name},
      ).toString(),
      extra: scanned,
    );
    if (item == null || !mounted) return;
    // Show where it went, even if a filter would have hidden it.
    setState(() {
      _storage = item.storage;
      _filter = FoodFilter.all;
    });
    _showUndo('${item.name} added', () => _food.remove(item.id));
  }

  void _remove(FoodItem item) {
    final (removed, index) = _food.remove(item.id);
    _showUndo('${item.name} removed', () => _food.restore(removed, index));
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final items = ref.watch(foodItemsProvider);
    final user = ref.watch(authControllerProvider).value;
    final showSwipeHint = ref.watch(swipeHintProvider).value ?? false;
    final firstName = user?.displayName.trim().split(' ').first ?? '';

    final inStorage = [
      for (final item in items)
        if (item.storage == _storage) item,
    ];
    final query = _query.trim().toLowerCase();
    final visible = [
      for (final item in inStorage)
        if (_filter.matches(item, today) &&
            item.name.toLowerCase().contains(query))
          item,
    ]..sort((a, b) => a.expiresOn.compareTo(b.expiresOn));
    final soon = [
      for (final item in visible)
        if (item.urgency(today) == ExpiryUrgency.soon) item,
    ];
    final later = [
      for (final item in visible)
        if (item.urgency(today) != ExpiryUrgency.soon) item,
    ];

    // Nudge the top card once, while the user hasn't swiped yet.
    String? peekId;
    if (showSwipeHint && !_peeked && visible.isNotEmpty) {
      peekId = (soon.isNotEmpty ? soon : later).first.id;
      _peeked = true;
    }

    return ScaffoldMessenger(
      key: _messenger,
      child: Scaffold(
        backgroundColor: AppColors.canvas,
        // Always in reach, while the list scrolls behind.
        bottomNavigationBar: _AddFoodButtons(
          onScan: () => _notYet('Scanning'),
          onAddManual: _addManually,
          // Scanning is a feature flag (by country), for signed-in users.
          onAddByScan:
              user != null &&
                  (ref.watch(featureEnabledProvider('barcodeScanning')).value ??
                      false)
              ? _scanAndAdd
              : null,
        ),
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: SafeArea(
            bottom: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(22, 10, 22, 20),
              children: [
                DashboardHeader(
                  fridgeName: 'Home',
                  userName: firstName.isEmpty ? 'there' : firstName,
                  today: today,
                  hasUnread: true,
                  onSwitchFridge: () => _notYet('Switching fridges'),
                  onNotifications: () => _notYet('Notifications'),
                ),
                const SizedBox(height: 18),
                FoodSearchField(
                  onChanged: (value) => setState(() => _query = value),
                ),
                const SizedBox(height: 10),
                FoodFilterBar(
                  selected: _filter,
                  counts: {
                    FoodFilter.all: inStorage.length,
                    FoodFilter.expiring: inStorage
                        .where((i) => FoodFilter.expiring.matches(i, today))
                        .length,
                  },
                  view: _view,
                  onSelected: (filter) => setState(() => _filter = filter),
                  onViewChanged: (view) => setState(() => _view = view),
                  onMoreFilters: () => _notYet('More filters'),
                ),
                const SizedBox(height: 18),
                StorageTabs(
                  selected: _storage,
                  counts: {
                    for (final location in StorageLocation.values)
                      location: items
                          .where((i) => i.storage == location)
                          .length,
                  },
                  onSelected: (storage) => setState(() => _storage = storage),
                ),
                const SizedBox(height: 18),
                Text(
                  'First dibs',
                  style: AppText.nunito(
                    20,
                    FontWeight.w800,
                    AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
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

class _AddFoodButtons extends StatelessWidget {
  const _AddFoodButtons({
    required this.onScan,
    required this.onAddManual,
    this.onAddByScan,
  });

  final VoidCallback onScan;
  final VoidCallback onAddManual;

  /// Long press on Add manual; null when scanning isn't available.
  final VoidCallback? onAddByScan;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(22, 12, 22, 12),
    decoration: const BoxDecoration(
      color: AppColors.canvas,
      boxShadow: [
        BoxShadow(
          color: Color(0x120D4F6B),
          offset: Offset(0, -2),
          blurRadius: 12,
        ),
      ],
    ),
    child: Row(
      spacing: 8,
      children: [
        Expanded(
          child: _AddButton(
            label: 'Scan',
            icon: LucideIcons.scanBarcode,
            filled: true,
            onTap: onScan,
          ),
        ),
        Expanded(
          child: _AddButton(
            label: 'Add manual',
            icon: LucideIcons.plus,
            filled: false,
            onTap: onAddManual,
            onLongPress: onAddByScan,
          ),
        ),
      ],
    ),
  );
}

class _AddButton extends StatelessWidget {
  const _AddButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
    this.onLongPress,
  });

  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: filled ? AppColors.shadowInk19 : AppColors.shadowInk8,
          offset: const Offset(0, 4),
          blurRadius: 12,
        ),
      ],
    ),
    child: Material(
      color: filled ? AppColors.brandPrimary : AppColors.surfaceBlue,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: filled
            ? BorderSide.none
            : const BorderSide(color: AppColors.textSecondary),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: SizedBox(
          height: 52,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              Icon(
                icon,
                size: 16,
                color: filled ? AppColors.surface : AppColors.brandPrimary,
              ),
              Text(
                label,
                style: AppText.nunito(
                  14,
                  FontWeight.w800,
                  filled ? AppColors.surface : AppColors.brandPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
