import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/features/food/domain/food_item.dart';

/// What the list can be ordered by, each either way round.
enum FoodSort {
  expiry(
    'Expiry date',
    'Soonest first',
    'Latest first',
    LucideIcons.calendarClock,
  ),
  added(
    'Recently added',
    'Newest first',
    'Oldest first',
    LucideIcons.calendarPlus,
  ),
  name('Name', 'A to Z', 'Z to A', LucideIcons.arrowDownAZ);

  const FoodSort(this.label, this.detail, this.reversedDetail, this.icon);

  final String label;

  /// Which way round it is, e.g. "Soonest first", and [reversed] the other.
  final String detail;
  final String reversedDetail;
  final IconData icon;

  int compare(FoodItem a, FoodItem b) => switch (this) {
    expiry => a.expiresOn.compareTo(b.expiresOn),
    // Food added before the app recorded it goes last, either way round.
    added => switch ((a.addedOn, b.addedOn)) {
      (final a?, final b?) => b.compareTo(a),
      (null, null) => 0,
      (null, _) => 1,
      (_, null) => -1,
    },
    name => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
  };
}

/// How the list is ordered: by what, and whether the other way round.
typedef FoodOrder = ({FoodSort by, bool reversed});

const defaultFoodOrder = (by: FoodSort.expiry, reversed: false);

extension FoodOrderCompare on FoodOrder {
  String get detail => reversed ? by.reversedDetail : by.detail;

  int compare(FoodItem a, FoodItem b) {
    if (by == FoodSort.added && (a.addedOn == null) != (b.addedOn == null)) {
      return by.compare(a, b);
    }
    return reversed ? by.compare(b, a) : by.compare(a, b);
  }
}

/// What the filters sheet can narrow the list to.
enum FoodFilter {
  all('All', LucideIcons.layers),
  expiring('Expiring', LucideIcons.alarmClock),
  dairy('Dairy', LucideIcons.milk),
  veg('Veg', LucideIcons.carrot),
  meat('Meat', LucideIcons.beef),
  fish('Fish', LucideIcons.fish);

  const FoodFilter(this.label, this.icon);

  final String label;
  final IconData icon;

  bool matches(FoodItem item, DateTime today) => switch (this) {
    all => true,
    expiring => item.urgency(today) == ExpiryUrgency.soon,
    dairy => item.category == FoodCategory.dairy,
    veg => item.category == FoodCategory.veg,
    meat => item.category == FoodCategory.meat,
    fish => item.category == FoodCategory.fish,
  };
}

enum FoodView { grid, list }

class FoodSearchField extends StatelessWidget {
  const FoodSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      borderSide: BorderSide(color: AppColors.textSecondary),
    );
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowInk10,
            offset: Offset(0, 1),
            blurRadius: 6,
          ),
        ],
      ),
      child: SizedBox(
        height: 44,
        // Fills the height, so the field and its shadow are one size.
        child: TextField(
          expands: true,
          maxLines: null,
          textAlignVertical: TextAlignVertical.center,
          onChanged: onChanged,
          textInputAction: TextInputAction.search,
          cursorColor: AppColors.brandAccent,
          style: AppText.nunito(13, FontWeight.w500, AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: 'Search food',
            hintStyle: AppText.nunito(
              13,
              FontWeight.w500,
              AppColors.textSecondary,
            ),
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 14, right: 9),
              child: Icon(
                LucideIcons.search,
                size: 18,
                color: AppColors.brandAccent,
              ),
            ),
            prefixIconConstraints: const BoxConstraints(),
            filled: true,
            fillColor: AppColors.surfaceBlue,
            isDense: true,
            contentPadding: const EdgeInsets.only(right: 14),
            border: border,
            enabledBorder: border,
            focusedBorder: border.copyWith(
              borderSide: const BorderSide(color: AppColors.brandAccent),
            ),
          ),
        ),
      ),
    );
  }
}

/// Lets the user pick how to order the list and a [FoodFilter], with [counts]
/// of what each filter shows. Returns the choice once they tap Show, or null
/// if they close the sheet without it.
Future<(FoodOrder, FoodFilter)?> showFoodFilterSheet(
  BuildContext context, {
  required FoodOrder order,
  required FoodFilter filter,
  required Map<FoodFilter, int> counts,
}) => showModalBottomSheet<(FoodOrder, FoodFilter)>(
  context: context,
  // Over the whole app: the tab's own navigator is under the floating bar.
  useRootNavigator: true,
  isScrollControlled: true,
  showDragHandle: true,
  backgroundColor: AppColors.canvas,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
  ),
  builder: (_) => _FilterSheet(order: order, filter: filter, counts: counts),
);

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({
    required this.order,
    required this.filter,
    required this.counts,
  });

  final FoodOrder order;
  final FoodFilter filter;
  final Map<FoodFilter, int> counts;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late FoodOrder _order = widget.order;
  late FoodFilter _filter = widget.filter;

  bool get _isDefault =>
      _order == defaultFoodOrder && _filter == FoodFilter.all;

  /// A new sort starts the usual way round; the current one flips.
  void _tapSort(FoodSort sort) => setState(
    () => _order = sort == _order.by
        ? (by: sort, reversed: !_order.reversed)
        : (by: sort, reversed: false),
  );

  @override
  Widget build(BuildContext context) {
    final count = widget.counts[_filter] ?? 0;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Sort & filter',
                    style: AppText.nunito(
                      20,
                      FontWeight.w800,
                      AppColors.textPrimary,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: _isDefault
                      ? null
                      : () => setState(() {
                          _order = defaultFoodOrder;
                          _filter = FoodFilter.all;
                        }),
                  icon: const Icon(LucideIcons.rotateCcw, size: 16),
                  label: const Text('Reset'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.brandAccent,
                    textStyle: AppText.nunito(
                      13,
                      FontWeight.w800,
                      AppColors.brandAccent,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const _SectionLabel('Sort by'),
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadowInk8,
                    offset: Offset(0, 2),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Material(
                type: MaterialType.transparency,
                child: Column(
                  children: [
                    for (final (i, sort) in FoodSort.values.indexed) ...[
                      if (i > 0)
                        const Divider(
                          height: 1,
                          indent: 52,
                          color: AppColors.surfaceBlue,
                        ),
                      _SortOption(
                        sort: sort,
                        order: sort == _order.by ? _order : null,
                        first: i == 0,
                        last: i == FoodSort.values.length - 1,
                        onTap: () => _tapSort(sort),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            const _SectionLabel('Show'),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1.25,
              children: [
                for (final filter in FoodFilter.values)
                  _FilterTile(
                    filter: filter,
                    count: widget.counts[filter] ?? 0,
                    selected: filter == _filter,
                    onTap: () => setState(() => _filter = filter),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: () => Navigator.pop(context, (_order, _filter)),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.brandPrimary,
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: AppText.nunito(
                  15,
                  FontWeight.w800,
                  AppColors.surface,
                ),
              ),
              child: Text('Show $count ${count == 1 ? 'food' : 'foods'}'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 4, bottom: 8),
    child: Text(
      text.toUpperCase(),
      style: AppText.nunito(
        11,
        FontWeight.w800,
        AppColors.textSecondary,
      ).copyWith(letterSpacing: 0.8),
    ),
  );
}

/// One row of the Sort by card: icon, label and which way round. The chosen
/// one shows a reverse mark, as tapping it again flips it.
class _SortOption extends StatelessWidget {
  const _SortOption({
    required this.sort,
    required this.order,
    required this.first,
    required this.last,
    required this.onTap,
  });

  final FoodSort sort;

  /// Set when this is the chosen sort.
  final FoodOrder? order;
  bool get selected => order != null;
  final bool first;
  final bool last;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    hint: selected ? 'Tap again to reverse' : null,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.vertical(
        top: first ? const Radius.circular(16) : Radius.zero,
        bottom: last ? const Radius.circular(16) : Radius.zero,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          spacing: 12,
          children: [
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: selected ? AppColors.brandAccent : AppColors.surfaceBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                sort.icon,
                size: 15,
                color: selected ? AppColors.surface : AppColors.brandAccent,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sort.label,
                    style: AppText.nunito(
                      14,
                      selected ? FontWeight.w800 : FontWeight.w600,
                      AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    order?.detail ?? sort.detail,
                    style: AppText.nunito(
                      11,
                      FontWeight.w500,
                      AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedOpacity(
              opacity: selected ? 1 : 0,
              duration: const Duration(milliseconds: 150),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: const ShapeDecoration(
                  color: AppColors.surfaceBlue,
                  shape: StadiumBorder(),
                ),
                child: AnimatedRotation(
                  // Half a turn each time it flips.
                  turns: (order?.reversed ?? false) ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: const Icon(
                    LucideIcons.arrowUpDown,
                    size: 15,
                    color: AppColors.brandAccent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// One tile of the Show grid: icon, label and how many it shows.
class _FilterTile extends StatelessWidget {
  const _FilterTile({
    required this.filter,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final FoodFilter filter;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? AppColors.surface : AppColors.textPrimary;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.brandAccent : AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: selected
              ? BorderSide.none
              : const BorderSide(color: AppColors.surfaceBlue, width: 1.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      filter.icon,
                      size: 18,
                      color: selected
                          ? AppColors.surface
                          : AppColors.brandAccent,
                    ),
                    const Spacer(),
                    Text(
                      '$count',
                      style: AppText.nunito(
                        12,
                        FontWeight.w700,
                        selected ? AppColors.surface : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  filter.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.nunito(13, FontWeight.w800, foreground),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The round button that opens [showFoodFilterSheet]; filled while the list
/// is sorted or filtered other than by default.
class FiltersButton extends StatelessWidget {
  const FiltersButton({super.key, required this.active, required this.onTap});

  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: 'Sort and filter',
    child: Semantics(
      button: true,
      selected: active,
      child: Material(
        color: active ? AppColors.brandAccent : AppColors.surfaceBlue,
        shape: CircleBorder(
          side: active
              ? BorderSide.none
              : const BorderSide(color: AppColors.textSecondary),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: 36,
            child: Icon(
              LucideIcons.slidersHorizontal,
              size: 20,
              color: active ? AppColors.surface : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    ),
  );
}

class ViewToggle extends StatelessWidget {
  const ViewToggle({super.key, required this.view, required this.onChanged});

  final FoodView view;
  final ValueChanged<FoodView> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(4),
    decoration: const ShapeDecoration(
      color: AppColors.surfaceBlue,
      shape: StadiumBorder(side: BorderSide(color: AppColors.textSecondary)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        for (final (option, icon, tooltip) in [
          (FoodView.grid, LucideIcons.layoutGrid, 'Grid view'),
          (FoodView.list, LucideIcons.list, 'List view'),
        ])
          Tooltip(
            message: tooltip,
            child: Semantics(
              selected: option == view,
              child: Material(
                color: option == view
                    ? AppColors.brandAccent
                    : AppColors.surfaceBlue,
                shape: const StadiumBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => onChanged(option),
                  child: SizedBox(
                    width: 40,
                    height: 32,
                    child: Center(
                      child: Icon(
                        icon,
                        size: 18,
                        color: option == view
                            ? AppColors.surface
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

/// Fridge / Freezer / Pantry, with how many items each holds.
class StorageTabs extends StatelessWidget {
  const StorageTabs({
    super.key,
    required this.selected,
    required this.counts,
    required this.onSelected,
  });

  final StorageLocation selected;
  final Map<StorageLocation, int> counts;
  final ValueChanged<StorageLocation> onSelected;

  @override
  Widget build(BuildContext context) => Row(
    spacing: 6,
    children: [
      for (final (location, icon, label) in [
        (StorageLocation.fridge, LucideIcons.refrigerator, 'Fridge'),
        (StorageLocation.freezer, LucideIcons.snowflake, 'Freezer'),
        (StorageLocation.pantry, LucideIcons.archive, 'Pantry'),
      ])
        Expanded(
          child: _StorageTab(
            icon: icon,
            label: label,
            count: counts[location] ?? 0,
            active: location == selected,
            onTap: () => onSelected(location),
          ),
        ),
    ],
  );
}

class _StorageTab extends StatelessWidget {
  const _StorageTab({
    required this.icon,
    required this.label,
    required this.count,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final int count;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: active
          ? BorderSide.none
          : const BorderSide(color: AppColors.textSecondary),
    );
    return Semantics(
      selected: active,
      button: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          boxShadow: active
              ? const [
                  BoxShadow(
                    color: AppColors.shadowInk25,
                    offset: Offset(0, 3),
                    blurRadius: 10,
                  ),
                ]
              : null,
        ),
        child: Material(
          color: active ? AppColors.brandPrimary : AppColors.surfaceBlue,
          shape: shape,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox(
              height: 40,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                // Shrinks rather than cutting the label off on narrow phones.
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    children: [
                      Icon(
                        icon,
                        size: 14,
                        color: active
                            ? AppColors.surface
                            : AppColors.brandAccent,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        label,
                        style: AppText.nunito(
                          10,
                          active ? FontWeight.w800 : FontWeight.w700,
                          active ? AppColors.surface : AppColors.brandPrimary,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '$count',
                        style: AppText.nunito(
                          10,
                          FontWeight.w500,
                          active ? AppColors.surface : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
