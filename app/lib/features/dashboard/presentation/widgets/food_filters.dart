import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_palette.dart';
import 'package:app/core/widgets/app_sheet.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/features/food/domain/food_images.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/l10n/l10n.dart';

/// What the list can be ordered by, each either way round. Labelled by
/// `sortLabel`, `sortDetail` and `sortDetailReversed`.
enum FoodSort {
  expiry(LucideIcons.calendarClock),
  added(LucideIcons.calendarPlus),
  name(LucideIcons.arrowDownAZ, LucideIcons.arrowDownZA);

  const FoodSort(this.icon, [IconData? reversedIcon])
    : _reversedIcon = reversedIcon;

  // `this.name`: a bare `name` is the [FoodSort.name] value.
  String label(AppLocalizations l10n) => l10n.sortLabel(this.name);

  /// Which way round it is, e.g. "Soonest first", or the other way round.
  String detail(AppLocalizations l10n, {bool reversed = false}) => reversed
      ? l10n.sortDetailReversed(this.name)
      : l10n.sortDetail(this.name);

  final IconData icon;
  final IconData? _reversedIcon;

  /// The icon for this sort, which may show which way round it is.
  IconData iconFor({required bool reversed}) =>
      reversed ? _reversedIcon ?? icon : icon;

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
  String detail(AppLocalizations l10n) => by.detail(l10n, reversed: reversed);

  int compare(FoodItem a, FoodItem b) {
    if (by == FoodSort.added && (a.addedOn == null) != (b.addedOn == null)) {
      return by.compare(a, b);
    }
    return reversed ? by.compare(b, a) : by.compare(a, b);
  }
}

/// The product categories the filters sheet offers, from how much food is in
/// each ([counts]): the [max] with the most, most first. [selected] takes the
/// last place if it isn't among them, so it can still be cleared.
List<String> topCategories(
  Map<String, int> counts, {
  String? selected,
  int max = 6,
}) {
  final top =
      [
        for (final MapEntry(:key, :value) in counts.entries)
          if (value > 0) key,
      ]..sort(
        (a, b) => counts[a] != counts[b]
            ? counts[b]!.compareTo(counts[a]!)
            : a.compareTo(b),
      );
  final shown = top.take(max).toList();
  if (selected != null && !shown.contains(selected)) {
    if (shown.length == max) shown.removeLast();
    shown.add(selected);
  }
  return shown;
}

/// A product category's name as shown: the empty one is "Other".
String categoryLabel(AppLocalizations l10n, String category) =>
    category.isEmpty ? l10n.typePickerOtherCategory : category;

enum FoodView { grid, list }

class FoodSearchField extends StatelessWidget {
  const FoodSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(10)),
      borderSide: BorderSide(color: context.palette.textSecondary),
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
          cursorColor: context.palette.brandAccent,
          style: AppText.nunito(
            13,
            FontWeight.w500,
            context.palette.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: context.l10n.dashboardSearchFood,
            hintStyle: AppText.nunito(
              13,
              FontWeight.w500,
              context.palette.textSecondary,
            ),
            prefixIcon: Padding(
              padding: EdgeInsets.only(left: 14, right: 9),
              child: Icon(
                LucideIcons.search,
                size: 18,
                color: context.palette.brandAccent,
              ),
            ),
            prefixIconConstraints: const BoxConstraints(),
            filled: true,
            fillColor: context.palette.surfaceBlue,
            isDense: true,
            contentPadding: const EdgeInsets.only(right: 14),
            border: border,
            enabledBorder: border,
            focusedBorder: border.copyWith(
              borderSide: BorderSide(color: context.palette.brandAccent),
            ),
          ),
        ),
      ),
    );
  }
}

/// Lets the user pick how to order the list, which applies at once through
/// [onOrderChanged], and a product category to show, from those with the most
/// food in [counts]. Returns the category once they tap Show, null for all of
/// them; nothing if they close the sheet without it. Reset applies at once
/// too, through [onReset], sort and category both.
Future<({String? category})?> showFoodFilterSheet(
  BuildContext context, {
  required FoodOrder order,
  required String? category,
  required Map<String, int> counts,
  required ValueChanged<FoodOrder> onOrderChanged,
  required VoidCallback onReset,
}) => showAppSheet<({String? category})>(
  context,
  builder: (_) => _FilterSheet(
    order: order,
    category: category,
    counts: counts,
    onOrderChanged: onOrderChanged,
    onReset: onReset,
  ),
);

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({
    required this.order,
    required this.category,
    required this.counts,
    required this.onOrderChanged,
    required this.onReset,
  });

  final FoodOrder order;
  final String? category;
  final Map<String, int> counts;
  final ValueChanged<FoodOrder> onOrderChanged;
  final VoidCallback onReset;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late FoodOrder _order = widget.order;
  late String? _category = widget.category;

  bool get _isDefault => _order == defaultFoodOrder && _category == null;

  void _setOrder(FoodOrder order) {
    setState(() => _order = order);
    widget.onOrderChanged(order);
  }

  /// A new sort starts the usual way round; the current one flips.
  void _tapSort(FoodSort sort) => _setOrder(
    sort == _order.by
        ? (by: sort, reversed: !_order.reversed)
        : (by: sort, reversed: false),
  );

  @override
  Widget build(BuildContext context) {
    final category = _category;
    final count = category == null
        ? widget.counts.values.fold(0, (sum, count) => sum + count)
        : widget.counts[category] ?? 0;
    final categories = topCategories(widget.counts, selected: category);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(sheetPadding, 0, sheetPadding, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SheetHeader(
              title: context.l10n.filtersTitle,
              trailing: TextButton.icon(
                onPressed: _isDefault
                    ? null
                    : () {
                        setState(() {
                          _order = defaultFoodOrder;
                          _category = null;
                        });
                        widget.onReset();
                      },
                icon: const Icon(LucideIcons.rotateCcw, size: 16),
                label: Text(context.l10n.filtersReset),
                style: TextButton.styleFrom(
                  foregroundColor: context.palette.brandAccent,
                  textStyle: AppText.nunito(
                    13,
                    FontWeight.w800,
                    context.palette.brandAccent,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _SectionLabel(context.l10n.filtersSortBy),
            DecoratedBox(
              decoration: BoxDecoration(
                color: context.palette.surface,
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
                        Divider(
                          height: 1,
                          indent: 52,
                          color: context.palette.surfaceBlue,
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
            if (categories.isNotEmpty) ...[
              const SizedBox(height: 22),
              _SectionLabel(context.l10n.filtersShow),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.25,
                children: [
                  for (final option in categories)
                    _CategoryTile(
                      category: option,
                      count: widget.counts[option] ?? 0,
                      selected: option == category,
                      // Tapping the chosen one again shows everything.
                      onTap: () => setState(
                        () => _category = option == category ? null : option,
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 22),
            FilledButton(
              onPressed: () => Navigator.pop(context, (category: category)),
              style: FilledButton.styleFrom(
                backgroundColor: context.palette.brandPrimary,
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: AppText.nunito(
                  15,
                  FontWeight.w800,
                  context.palette.surface,
                ),
              ),
              child: Text(context.l10n.filtersShowCount(count)),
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
        context.palette.textSecondary,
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
    hint: selected ? context.l10n.filtersTapToReverse : null,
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
                color: selected
                    ? context.palette.brandAccent
                    : context.palette.surfaceBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                sort.iconFor(reversed: order?.reversed ?? false),
                size: 15,
                color: selected
                    ? context.palette.surface
                    : context.palette.brandAccent,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sort.label(context.l10n),
                    style: AppText.nunito(
                      14,
                      selected ? FontWeight.w800 : FontWeight.w600,
                      context.palette.textPrimary,
                    ),
                  ),
                  Text(
                    order?.detail(context.l10n) ?? sort.detail(context.l10n),
                    style: AppText.nunito(
                      11,
                      FontWeight.w500,
                      context.palette.textSecondary,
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
                decoration: ShapeDecoration(
                  color: context.palette.surfaceBlue,
                  shape: StadiumBorder(),
                ),
                child: AnimatedRotation(
                  // Half a turn each time it flips.
                  turns: (order?.reversed ?? false) ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    LucideIcons.arrowUpDown,
                    size: 15,
                    color: context.palette.brandAccent,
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

/// One tile of the Show grid: the category's art, name and how much food is
/// in it.
class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String category;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected
        ? context.palette.surface
        : context.palette.textPrimary;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? context.palette.brandAccent : context.palette.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: selected
              ? BorderSide.none
              : BorderSide(color: context.palette.surfaceBlue, width: 1.5),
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
                    _CategoryArt(category),
                    const Spacer(),
                    Text(
                      '$count',
                      style: AppText.nunito(
                        12,
                        FontWeight.w700,
                        selected
                            ? context.palette.surface
                            : context.palette.textSecondary,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  categoryLabel(context.l10n, category),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.nunito(
                    12,
                    FontWeight.w800,
                    foreground,
                  ).copyWith(height: 1.2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A category's art, as on the food cards' badge, in a small white circle,
/// so it reads on a chosen tile too. A tag for a category without art.
class _CategoryArt extends StatelessWidget {
  const _CategoryArt(this.category);

  final String category;

  @override
  Widget build(BuildContext context) {
    final art = FoodImages.categoryArt(category);
    return Container(
      width: 26,
      height: 26,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.palette.surface,
        shape: BoxShape.circle,
      ),
      child: art == null
          ? Icon(LucideIcons.tag, size: 16, color: context.palette.brandAccent)
          : SvgPicture.asset(art),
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
    message: context.l10n.filtersButton,
    child: Semantics(
      button: true,
      selected: active,
      child: Material(
        color: active
            ? context.palette.brandAccent
            : context.palette.surfaceBlue,
        shape: CircleBorder(
          side: active
              ? BorderSide.none
              : BorderSide(color: context.palette.textSecondary),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: 36,
            child: Icon(
              LucideIcons.slidersHorizontal,
              size: 20,
              color: active
                  ? context.palette.surface
                  : context.palette.textPrimary,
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
    decoration: ShapeDecoration(
      color: context.palette.surfaceBlue,
      shape: StadiumBorder(
        side: BorderSide(color: context.palette.textSecondary),
      ),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        for (final (option, icon, tooltip) in [
          (
            FoodView.grid,
            LucideIcons.layoutGrid,
            context.l10n.dashboardGridView,
          ),
          (FoodView.list, LucideIcons.list, context.l10n.dashboardListView),
        ])
          Tooltip(
            message: tooltip,
            child: Semantics(
              selected: option == view,
              child: Material(
                color: option == view
                    ? context.palette.brandAccent
                    : context.palette.surfaceBlue,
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
                            ? context.palette.surface
                            : context.palette.textSecondary,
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
    this.storages = StorageLocation.values,
    this.labelFor,
    required this.selected,
    required this.counts,
    required this.onSelected,
  });

  /// The fridge space's kinds of storage; all of them without one.
  final List<StorageLocation> storages;

  /// A container's own name for a tab, or null for the usual name.
  final String? Function(StorageLocation)? labelFor;
  final StorageLocation selected;
  final Map<StorageLocation, int> counts;
  final ValueChanged<StorageLocation> onSelected;

  @override
  Widget build(BuildContext context) => Row(
    spacing: 6,
    children: [
      for (final (location, icon) in [
        (StorageLocation.fridge, LucideIcons.refrigerator),
        (StorageLocation.freezer, LucideIcons.snowflake),
        (StorageLocation.pantry, LucideIcons.archive),
      ].where((s) => storages.contains(s.$1)))
        Expanded(
          child: _StorageTab(
            icon: icon,
            label:
                labelFor?.call(location) ?? context.l10n.storage(location.name),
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
          : BorderSide(color: context.palette.textSecondary),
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
          color: active
              ? context.palette.brandPrimary
              : context.palette.surfaceBlue,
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
                            ? context.palette.surface
                            : context.palette.brandAccent,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        label,
                        style: AppText.nunito(
                          10,
                          active ? FontWeight.w800 : FontWeight.w700,
                          active
                              ? context.palette.surface
                              : context.palette.brandPrimary,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '$count',
                        style: AppText.nunito(
                          10,
                          FontWeight.w500,
                          active
                              ? context.palette.surface
                              : context.palette.textSecondary,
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
