import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_palette.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/features/food/domain/food_images.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/food/presentation/widgets/food_image.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/l10n/product_names.dart';

DateFormat _shortDate(BuildContext context) =>
    DateFormat.MMMd(context.l10n.localeName);

/// A food item on the dashboard: a white card, its expiry in the urgency
/// colour. [compact] is the two-column grid layout.
///
/// It has square corners: SwipeableFoodCard rounds it, together with what
/// shows behind it, so its edge meets that cleanly while it slides.
class FoodCard extends StatelessWidget {
  const FoodCard({
    super.key,
    required this.item,
    required this.today,
    this.compact = false,
    this.thresholds = defaultThresholds,
  });

  final FoodItem item;
  final DateTime today;
  final bool compact;

  /// The fridge space's expiry warnings, which colour the date.
  final ExpiryThresholds thresholds;

  @override
  Widget build(BuildContext context) {
    final urgency = item.urgency(today, thresholds);
    final statusColor = urgencyColor(urgency);
    return Container(
      constraints: BoxConstraints(
        minHeight: compact || urgency != ExpiryUrgency.soon ? 88 : 100,
      ),
      padding: const EdgeInsets.all(12),
      color: context.palette.surface,
      child: compact ? _buildCompact(statusColor) : _buildRow(statusColor),
    );
  }

  Widget _buildRow(Color statusColor) => Row(
    children: [
      _FoodIcon(item),
      const SizedBox(width: 12),
      Expanded(child: _Details(item)),
      const SizedBox(width: 12),
      // At least the design's 52 px, wider for "150 days"; the details shrink.
      ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 52),
        child: _ExpiryIndicator(item, today: today, color: statusColor),
      ),
    ],
  );

  Widget _buildCompact(Color statusColor) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FoodIcon(item),
          const SizedBox(width: 8),
          Expanded(
            child: Align(
              alignment: Alignment.topRight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: _ExpiryIndicator(item, today: today, color: statusColor),
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      _Details(item),
    ],
  );

  static Color urgencyColor(ExpiryUrgency urgency) => switch (urgency) {
    ExpiryUrgency.soon => AppColors.statusSoon,
    ExpiryUrgency.upcoming => AppColors.statusUpcoming,
    ExpiryUrgency.later => AppColors.statusFresh,
  };

  // The design has no fish or "other" colour yet, so those use the plain blue.
  static Color categoryColor(BuildContext context, FoodCategory category) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return switch (category) {
      FoodCategory.meat =>
        dark ? AppColors.darkCategoryMeat : AppColors.categoryMeat,
      FoodCategory.dairy =>
        dark ? AppColors.darkCategoryDairy : AppColors.categoryDairy,
      FoodCategory.veg =>
        dark ? AppColors.darkCategoryProduce : AppColors.categoryProduce,
      FoodCategory.eggs =>
        dark ? AppColors.darkCategoryEggs : AppColors.categoryEggs,
      FoodCategory.fish || FoodCategory.other => context.palette.surfaceBlue,
    };
  }
}

/// The food's photo, or its icon when its type has no photo, with its
/// product category's badge on the bottom right corner.
class _FoodIcon extends StatelessWidget {
  const _FoodIcon(this.item);

  final FoodItem item;

  @override
  Widget build(BuildContext context) {
    final type = context.typeName(item.productCategory, item.productType);
    final photo = Container(
      width: 60,
      height: 60,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.palette.surface.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: FoodImage(
        item.imagePath,
        semanticLabel: type,
        fallback: Icon(
          item.icon,
          size: 30,
          color: context.palette.brandPrimary,
          semanticLabel: type,
        ),
      ),
    );
    final art = FoodImages.categoryArt(item.productCategory);
    if (art == null) return photo;
    // Over the photo's corner, not clipped by it.
    return Stack(
      clipBehavior: Clip.none,
      children: [
        photo,
        Positioned(
          right: -5,
          bottom: -5,
          child: _CategoryBadge(
            art: art,
            label: context.categoryName(item.productCategory),
          ),
        ),
      ],
    );
  }
}

/// A product category's 2D art in a small white circle.
class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.art, required this.label});

  final String art;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    width: 24,
    height: 24,
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: context.palette.surface,
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: AppColors.shadowInk19,
          offset: Offset(0, 1),
          blurRadius: 3,
        ),
      ],
    ),
    child: SvgPicture.asset(art, semanticsLabel: label),
  );
}

class _Details extends StatelessWidget {
  const _Details(this.item);

  final FoodItem item;

  @override
  Widget build(BuildContext context) {
    final openedOn = item.openedOn;
    final openedExpiresOn = item.openedExpiresOn;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.foodName(item),
          style: AppText.nunito(
            15,
            FontWeight.w800,
            context.palette.textPrimary,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          [
            if (item.amount.isNotEmpty) item.amount,
            openedOn == null
                ? context.l10n.foodUnopened
                : context.l10n.foodOpenedOn(openedOn),
          ].join(' · '),
          style: AppText.nunito(
            12,
            FontWeight.w500,
            context.palette.brandPrimary,
          ),
        ),
        if (openedExpiresOn != null) ...[
          const SizedBox(height: 4),
          _ExpirySticker(from: item.bestBefore, to: openedExpiresOn),
        ],
      ],
    );
  }
}

/// "2 Nov → 29 Oct": the printed date, and the earlier one now it's open.
class _ExpirySticker extends StatelessWidget {
  const _ExpirySticker({required this.from, required this.to});

  final DateTime from;
  final DateTime to;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
    decoration: BoxDecoration(
      color: context.palette.surfaceBlue,
      border: Border.all(color: context.palette.textSecondary),
      borderRadius: BorderRadius.circular(100),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          LucideIcons.alarmClock,
          size: 11,
          color: context.palette.brandAccent,
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            '${_shortDate(context).format(from)} → ${_shortDate(context).format(to)}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.nunito(
              10,
              FontWeight.w700,
              context.palette.brandPrimary,
            ),
          ),
        ),
      ],
    ),
  );
}

class _ExpiryIndicator extends StatelessWidget {
  const _ExpiryIndicator(this.item, {required this.today, required this.color});

  final FoodItem item;
  final DateTime today;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final days = item.daysLeft(today);
    return Column(
      children: [
        Text(
          switch (days) {
            < 0 => context.l10n.foodExpired,
            0 => context.l10n.foodToday,
            _ => context.l10n.foodDaysLeft(days),
          },
          maxLines: 1,
          style: AppText.nunito(16, FontWeight.w800, color),
        ),
        const SizedBox(height: 1),
        Text(
          _shortDate(context).format(item.expiresOn),
          style: AppText.nunito(
            10,
            FontWeight.w500,
            context.palette.brandPrimary,
          ),
        ),
      ],
    );
  }
}
