import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/theme/app_text.dart';
import 'package:app/core/widgets/app_sheet.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/food/presentation/widgets/food_image.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/l10n/product_names.dart';

/// A tapped food card: its details, and what can be done with it. The sheet
/// closes before an action runs, so the Dashboard can offer Undo.
Future<void> showFoodDetails(
  BuildContext context, {
  required FoodItem item,
  required DateTime today,
  required List<StorageLocation> moveTo,
  required VoidCallback? onOpened,
  required VoidCallback onEdited,
  required ValueChanged<StorageLocation> onMoved,
  required VoidCallback onRemoved,
}) {
  final l10n = context.l10n;
  final date = DateFormat('EEE, d MMM y', l10n.localeName);
  final type = context.typeName(item.productCategory, item.productType);
  final days = item.daysLeft(today);
  void close(VoidCallback action) {
    // The sheet is on the root navigator (showAppSheet), above the Dashboard's.
    Navigator.of(context, rootNavigator: true).pop();
    action();
  }

  final scheme = Theme.of(context).colorScheme;
  // In pairs of the same size: Mark opened beside Remove, then Edit beside
  // the first move.
  // The same padding for all, and small enough for "Move to Pantry" to fit.
  const padding = EdgeInsets.symmetric(horizontal: 12);
  final outlined = OutlinedButton.styleFrom(padding: padding);
  final buttons = [
    if (onOpened != null)
      FilledButton.icon(
        onPressed: () => close(onOpened),
        style: FilledButton.styleFrom(padding: padding),
        icon: const Icon(LucideIcons.lockOpen),
        label: Text(l10n.foodMarkOpened),
      ),
    FilledButton.icon(
      onPressed: () => close(onRemoved),
      style: FilledButton.styleFrom(
        padding: padding,
        backgroundColor: scheme.error,
        foregroundColor: scheme.onError,
      ),
      icon: const Icon(LucideIcons.trash),
      label: Text(l10n.foodRemove),
    ),
    OutlinedButton.icon(
      onPressed: () => close(onEdited),
      style: outlined,
      icon: const Icon(LucideIcons.pencil),
      label: Text(l10n.foodEdit),
    ),
    for (final to in moveTo)
      OutlinedButton.icon(
        onPressed: () => close(() => onMoved(to)),
        style: outlined,
        icon: Icon(switch (to) {
          StorageLocation.fridge => LucideIcons.refrigerator,
          StorageLocation.freezer => LucideIcons.snowflake,
          StorageLocation.pantry => LucideIcons.archive,
        }),
        label: Text(l10n.foodDetailsMoveTo(l10n.storage(to.name))),
      ),
  ];
  return showAppSheet(
    context,
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 6,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: SizedBox.square(
                dimension: 48,
                child: FoodImage(
                  item.imagePath,
                  semanticLabel: type,
                  fallback: Icon(item.icon, size: 32, color: scheme.primary),
                ),
              ),
              title: Text(
                context.foodName(item),
                style: AppText.nunito(20, FontWeight.w800, scheme.onSurface),
              ),
              subtitle: Text(
                [
                  item.amount,
                  l10n.storage(item.storage.name),
                ].where((s) => s.isNotEmpty).join(' · '),
              ),
            ),
            for (final (label, value) in [
              (l10n.foodDetailsType, type),
              if (item.subcategory case final subcategory?)
                (l10n.foodDetailsSubcategory, subcategory),
              (l10n.addFoodBestBefore, date.format(item.bestBefore)),
              if (item.openedOn case final opened?)
                (l10n.foodDetailsOpened, date.format(opened)),
              (
                l10n.foodDetailsEatBy,
                '${date.format(item.expiresOn)} · ${switch (days) {
                  < 0 => l10n.foodDetailsExpiredDaysAgo(-days),
                  0 => l10n.foodDetailsToday,
                  _ => l10n.foodDetailsInDays(days),
                }}',
              ),
            ])
              Text.rich(
                TextSpan(
                  text: '$label  ',
                  style: AppText.nunito(
                    14,
                    FontWeight.w800,
                    scheme.onSurfaceVariant,
                  ),
                  children: [
                    TextSpan(
                      text: value,
                      style: AppText.nunito(
                        14,
                        FontWeight.w600,
                        scheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 10),
            for (var i = 0; i < buttons.length; i += 2)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  // As the Column's, so the gaps are even.
                  spacing: 6,
                  children: [
                    for (final button in buttons.skip(i).take(2))
                      Expanded(child: button),
                  ],
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
