import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/features/food/domain/food_item.dart';

/// What the filters sheet can narrow the list to.
enum FoodFilter {
  all('All'),
  expiring('Expiring'),
  dairy('Dairy'),
  veg('Veg'),
  meat('Meat'),
  fish('Fish');

  const FoodFilter(this.label);

  final String label;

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

/// Lets the user pick a [FoodFilter], showing [counts] next to the filters
/// that have one. Returns the filter picked, or null if dismissed.
Future<FoodFilter?> showFoodFilterSheet(
  BuildContext context, {
  required FoodFilter selected,
  required Map<FoodFilter, int> counts,
}) => showModalBottomSheet<FoodFilter>(
  context: context,
  // Over the whole app: the tab's own navigator is under the floating bar.
  useRootNavigator: true,
  backgroundColor: AppColors.canvas,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
  ),
  builder: (context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          Text(
            'Show',
            style: AppText.nunito(18, FontWeight.w800, AppColors.textPrimary),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final filter in FoodFilter.values)
                _Chip(
                  label: [
                    filter.label,
                    if (counts[filter] case final count?) '$count',
                  ].join(' '),
                  selected: filter == selected,
                  onTap: () => Navigator.pop(context, filter),
                ),
            ],
          ),
        ],
      ),
    ),
  ),
);

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    button: true,
    child: Material(
      color: selected ? AppColors.brandAccent : AppColors.surfaceBlue,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            label,
            style: AppText.labelLarge(
              selected ? AppColors.surface : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    ),
  );
}

/// The round button that opens [showFoodFilterSheet]; filled while a filter
/// other than [FoodFilter.all] is on.
class FiltersButton extends StatelessWidget {
  const FiltersButton({super.key, required this.active, required this.onTap});

  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: 'Filters',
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
