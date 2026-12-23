import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/food/presentation/widgets/food_image.dart';

/// A tapped food card: its details, and what can be done with it. The sheet
/// closes before an action runs, so the Dashboard can offer Undo.
Future<void> showFoodDetails(
  BuildContext context, {
  required FoodItem item,
  required DateTime today,
  required List<StorageLocation> moveTo,
  required VoidCallback? onOpened,
  required ValueChanged<StorageLocation> onMoved,
  required VoidCallback onRemoved,
}) {
  final date = DateFormat('EEE, d MMM y');
  final days = item.daysLeft(today);
  void close(VoidCallback action) {
    Navigator.pop(context);
    action();
  }

  return showModalBottomSheet(
    context: context,
    showDragHandle: true,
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
                  semanticLabel: item.productType,
                  fallback: Icon(
                    item.icon,
                    size: 32,
                    color: AppColors.brandPrimary,
                  ),
                ),
              ),
              title: Text(item.name, style: AppText.title),
              subtitle: Text(
                [
                  item.amount,
                  item.storage.label,
                ].where((s) => s.isNotEmpty).join(' · '),
              ),
            ),
            for (final (label, value) in [
              ('Type', item.productType),
              ('Best before', date.format(item.bestBefore)),
              if (item.openedOn case final opened?)
                ('Opened', date.format(opened)),
              (
                'Eat by',
                '${date.format(item.expiresOn)} · ${switch (days) {
                  < 0 => 'expired ${-days} d ago',
                  0 => 'today',
                  _ => 'in $days d',
                }}',
              ),
            ])
              Text.rich(
                TextSpan(
                  text: '$label  ',
                  style: AppText.fieldName,
                  children: [TextSpan(text: value, style: AppText.fieldValue)],
                ),
              ),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                if (onOpened != null)
                  FilledButton.icon(
                    onPressed: () => close(onOpened),
                    icon: const Icon(LucideIcons.lockOpen),
                    label: const Text('Mark opened'),
                  ),
                for (final to in moveTo)
                  OutlinedButton.icon(
                    onPressed: () => close(() => onMoved(to)),
                    icon: Icon(switch (to) {
                      StorageLocation.fridge => LucideIcons.refrigerator,
                      StorageLocation.freezer => LucideIcons.snowflake,
                      StorageLocation.pantry => LucideIcons.archive,
                    }),
                    label: Text('Move to ${to.label}'),
                  ),
                TextButton.icon(
                  onPressed: () => close(onRemoved),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.statusSoon,
                  ),
                  icon: const Icon(LucideIcons.trash),
                  label: const Text('Remove'),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
