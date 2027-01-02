import 'package:material_ui/material_ui.dart';
import 'package:diacritic/diacritic.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/core/theme/app_palette.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/core/widgets/app_sheet.dart';
import 'package:app/features/dashboard/presentation/widgets/food_card.dart';
import 'package:app/features/food/data/product_catalog_api.dart';
import 'package:app/features/food/domain/food_groups.dart';
import 'package:app/features/food/domain/food_icons.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/food/domain/product_type.dart';
import 'package:app/features/food/presentation/widgets/food_image.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/l10n/product_names.dart';

/// Asks which product type something is, from the backend's catalogue: first
/// the category, then a type in it. Only lists types that are kept in
/// [storage], with how long they keep there. Starts in [category] when given,
/// e.g. the category of the type picked before. The categories are listed
/// under their [FoodGroup].
Future<ProductType?> showProductTypePicker(
  BuildContext context, {
  required StorageLocation storage,
  String? category,
}) => showAppSheet<ProductType>(
  context,
  heightFactor: 0.85,
  builder: (_) =>
      _ProductTypePicker(storage: storage, initialCategory: category),
);

/// An icon on a food group's colour, as on the Expiry Defaults screen.
class _Emblem extends StatelessWidget {
  const _Emblem({required this.icon, required this.group});

  final IconData icon;
  final FoodCategory group;

  @override
  Widget build(BuildContext context) => Container(
    width: 30,
    height: 34,
    decoration: BoxDecoration(
      color: FoodCard.categoryColor(context, group),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Icon(icon, size: 17, color: context.palette.textPrimary),
  );
}

/// A product type's photo, or its icon on its food group's colour when the
/// type has no photo.
class ProductTypeEmblem extends StatelessWidget {
  const ProductTypeEmblem(this.type, {super.key});

  final ProductType type;

  @override
  Widget build(BuildContext context) => Container(
    width: 30,
    height: 34,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
    child: FoodImage(
      type.imagePath,
      semanticLabel: context.typeName(type.category, type.name),
      fallback: _Emblem(icon: type.icon, group: type.group),
    ),
  );
}

class _ProductTypePicker extends ConsumerStatefulWidget {
  const _ProductTypePicker({required this.storage, this.initialCategory});

  final StorageLocation storage;
  final String? initialCategory;

  @override
  ConsumerState<_ProductTypePicker> createState() => _ProductTypePickerState();
}

class _ProductTypePickerState extends ConsumerState<_ProductTypePicker> {
  final _search = TextEditingController();
  String _query = '';

  /// The category whose types are shown; null while choosing a category.
  late String? _category = widget.initialCategory;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _openCategory(String? category) {
    _search.clear();
    setState(() {
      _category = category;
      _query = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final types = ref.watch(productTypesProvider);
    final category = _category;
    // Back, the arrow by the title, or a swipe to the right, steps out of a
    // category before back closes the sheet.
    return PopScope(
      canPop: category == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _openCategory(null);
      },
      child: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (category != null && details.primaryVelocity! > 300) {
            _openCategory(null);
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: sheetPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SheetHeader(
                leading: category == null
                    ? null
                    : IconButton(
                        onPressed: () => _openCategory(null),
                        tooltip: context.l10n.typePickerAllCategories,
                        icon: const Icon(LucideIcons.arrowLeft, size: 24),
                        color: context.palette.brandPrimary,
                        // Close to the title, the arrow's edge in line with
                        // the sheet's.
                        style: IconButton.styleFrom(padding: EdgeInsets.zero),
                        constraints: const BoxConstraints.tightFor(
                          width: 36,
                          height: 40,
                        ),
                        alignment: Alignment.centerLeft,
                      ),
                title: category == null
                    ? context.l10n.typePickerTitle
                    : context.categoryName(category),
                subtitle: context.l10n.typePickerKeepsIn(widget.storage.name),
              ),
              const SizedBox(height: 16),
              _SearchField(
                controller: _search,
                hint: switch (category) {
                  null => context.l10n.typePickerSearchAll,
                  '' => context.l10n.typePickerSearchOther,
                  _ => context.l10n.typePickerSearchCategory(
                    context.categoryName(category),
                  ),
                },
                onChanged: (value) => setState(() => _query = value),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: switch (types) {
                  AsyncData(:final value) => _buildList(value),
                  AsyncError(:final error) => _LoadError(
                    message: ApiException.messageFor(error, context.l10n),
                    onRetry: () => ref.invalidate(productTypesProvider),
                  ),
                  _ => const Center(child: CircularProgressIndicator()),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildList(List<ProductType> all) {
    final category = _category;
    final query = _query.trim().toLowerCase();
    void select(ProductType type) => Navigator.pop(context, type);
    // In the order of the names as shown, which are translated; "Other" first,
    // as in English. Accents are ignored, so Polish "łosoś" comes among the
    // l's, not after z; except in Danish, where æ, ø and å do come after z.
    final foldAccents = Localizations.localeOf(context).languageCode != 'da';
    String sortKey(String name) {
      final lower = name.toLowerCase();
      return foldAccents ? removeDiacritics(lower) : lower;
    }

    String categoryKey(String category) =>
        category.isEmpty ? '' : sortKey(context.categoryName(category));
    final fitting = [
      for (final type in all)
        if (type.keepsIn(widget.storage)) type,
    ];
    final sortKeys = {
      for (final type in fitting)
        type: (
          categoryKey(type.category),
          sortKey(context.typeName(type.category, type.name)),
        ),
    };
    fitting.sort((a, b) {
      final (ac, an) = sortKeys[a]!;
      final (bc, bn) = sortKeys[b]!;
      return ac != bc ? ac.compareTo(bc) : an.compareTo(bn);
    });

    if (category == null && query.isEmpty) {
      return _CategoryList(types: fitting, onSelected: _openCategory);
    }
    // Searching from the top looks through every category.
    final inScope = [
      for (final type in fitting)
        if (category == null || type.category == category) type,
    ];
    // The English names match too.
    bool matchesQuery(String shown, String english) =>
        shown.toLowerCase().contains(query) ||
        english.toLowerCase().contains(query);
    final matches = [
      for (final type in inScope)
        if (matchesQuery(
              context.typeName(type.category, type.name),
              type.name,
            ) ||
            (category == null &&
                matchesQuery(
                  context.categoryName(type.category),
                  type.category,
                )))
          type,
    ];
    return _TypeList(
      types: matches,
      storage: widget.storage,
      showCategories: category == null,
      onSelected: select,
    );
  }
}

/// Each category once, with how many types it has, under its [FoodGroup]'s
/// name.
class _CategoryList extends StatelessWidget {
  const _CategoryList({required this.types, required this.onSelected});

  final List<ProductType> types;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final counts = <String, int>{};
    for (final type in types) {
      counts[type.category] = (counts[type.category] ?? 0) + 1;
    }
    // In the group's order, then any categories it doesn't list.
    List<String> categoriesIn(FoodGroup group) => [
      for (final category in group.categories)
        if (counts.containsKey(category)) category,
      for (final category in counts.keys)
        if (FoodGroup.of(category) == group &&
            !group.categories.contains(category))
          category,
    ];
    return ListView(
      // Clear of Android's navigation bar too.
      padding: EdgeInsets.only(
        bottom: 24 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        for (final group in FoodGroup.values)
          if (categoriesIn(group) case final categories
              when categories.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.only(
                top: group == FoodGroup.values.first ? 0 : 16,
                bottom: 4,
              ),
              // As the filter sheet's section labels.
              child: Text(
                context.l10n.typePickerGroup(group.name).toUpperCase(),
                style: AppText.nunito(
                  11,
                  FontWeight.w800,
                  context.palette.textSecondary,
                ).copyWith(letterSpacing: 0.8),
              ),
            ),
            for (final category in categories)
              InkWell(
                onTap: () => onSelected(category),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    spacing: 8,
                    children: [
                      _Emblem(
                        icon:
                            FoodIcons.categoryIcons[category] ??
                            FoodIcons.fallback,
                        group: FoodCategory.fromProduct(category, ''),
                      ),
                      Expanded(
                        child: Text(
                          context.categoryName(category),
                          style: AppText.nunito(
                            13,
                            FontWeight.w800,
                            context.palette.textPrimary,
                          ),
                        ),
                      ),
                      Text(
                        context.l10n.typePickerTypeCount(counts[category]!),
                        style: AppText.nunito(
                          11,
                          FontWeight.w400,
                          context.palette.textSecondary,
                        ),
                      ),
                      Icon(
                        LucideIcons.chevronRight,
                        size: 16,
                        color: context.palette.brandAccent,
                      ),
                    ],
                  ),
                ),
              ),
          ],
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.hint,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide(color: context.palette.textSecondary),
    );
    return SizedBox(
      height: 40,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        cursorColor: context.palette.brandAccent,
        style: AppText.nunito(13, FontWeight.w600, context.palette.textPrimary),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: AppText.nunito(
            12,
            FontWeight.w400,
            context.palette.textSecondary,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 12, right: 8),
            child: Icon(
              LucideIcons.search,
              size: 16,
              color: context.palette.brandAccent,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(),
          filled: true,
          fillColor: context.palette.surface,
          contentPadding: const EdgeInsets.only(right: 12),
          border: border,
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: BorderSide(color: context.palette.brandAccent),
          ),
        ),
      ),
    );
  }
}

/// The types, under their category's name when [showCategories].
class _TypeList extends StatelessWidget {
  const _TypeList({
    required this.types,
    required this.storage,
    required this.showCategories,
    required this.onSelected,
  });

  final List<ProductType> types;
  final StorageLocation storage;
  final bool showCategories;
  final ValueChanged<ProductType> onSelected;

  @override
  Widget build(BuildContext context) {
    if (types.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 24),
        child: Text(
          context.l10n.typePickerNoMatches,
          textAlign: TextAlign.center,
          style: AppText.nunito(
            14,
            FontWeight.w600,
            context.palette.textSecondary,
          ),
        ),
      );
    }
    final rows = <Widget>[];
    String? category;
    for (final type in types) {
      if (showCategories && type.category != category) {
        category = type.category;
        rows.add(
          Padding(
            padding: EdgeInsets.only(top: rows.isEmpty ? 0 : 16, bottom: 4),
            child: Text(
              context.categoryName(category),
              style: AppText.nunito(
                11,
                FontWeight.w800,
                context.palette.textPrimary,
              ),
            ),
          ),
        );
      }
      rows.add(
        _TypeRow(
          type,
          days: type.expiryDaysIn(storage)!,
          onTap: () => onSelected(type),
        ),
      );
    }
    return ListView(
      // Clear of Android's navigation bar too.
      padding: EdgeInsets.only(
        bottom: 24 + MediaQuery.paddingOf(context).bottom,
      ),
      children: rows,
    );
  }
}

class _TypeRow extends StatelessWidget {
  const _TypeRow(this.type, {required this.days, required this.onTap});

  final ProductType type;

  /// How long it keeps where it's going.
  final int days;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        spacing: 8,
        children: [
          ProductTypeEmblem(type),
          Expanded(
            child: Text(
              context.typeName(type.category, type.name),
              style: AppText.nunito(
                13,
                FontWeight.w800,
                context.palette.textPrimary,
              ),
            ),
          ),
          Text(
            context.l10n.typePickerDaysShort(days),
            style: AppText.nunito(
              11,
              FontWeight.w400,
              context.palette.textSecondary,
            ),
          ),
        ],
      ),
    ),
  );
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const SizedBox(height: 24),
      Text(
        message,
        textAlign: TextAlign.center,
        style: AppText.nunito(14, FontWeight.w600, context.palette.textPrimary),
      ),
      TextButton(onPressed: onRetry, child: Text(context.l10n.commonTryAgain)),
    ],
  );
}
