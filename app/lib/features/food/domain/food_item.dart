import 'package:flutter/widgets.dart';

import 'package:app/features/food/domain/food_icons.dart';
import 'package:app/features/food/domain/food_images.dart';
import 'package:app/features/notifications/domain/notification_settings.dart';

enum StorageLocation { fridge, freezer, pantry }

extension StorageLocationLabel on StorageLocation {
  String get label => '${name[0].toUpperCase()}${name.substring(1)}';
}

/// The app's own food groups, for the filter chips and card colours.
enum FoodCategory {
  meat,
  fish,
  dairy,
  veg,
  eggs,
  other;

  /// The group for a backend product category and type, e.g. "Dairy & Eggs" /
  /// "Eggs (in shell)" is eggs.
  static FoodCategory fromProduct(String category, String type) {
    bool matches(String text, String words) =>
        RegExp('\\b($words)\\b', caseSensitive: false).hasMatch(text);

    if (matches(type, 'eggs?')) return eggs;
    if (matches(category, 'seafood') ||
        matches(type, 'fish|salmon|tuna|cod|shrimp|shellfish|prawns?')) {
      return fish;
    }
    if (matches(category, 'meat|poultry')) return meat;
    if (matches(category, 'dairy')) return dairy;
    if (matches(category, 'vegetables?|fruits?')) return veg;
    return other;
  }
}

/// How soon something needs eating, which colours its card.
enum ExpiryUrgency { soon, upcoming, later }

/// Days left at which food is [ExpiryUrgency.soon] / upcoming: the fridge
/// space's expiry notification settings, by default the notifications' own.
typedef ExpiryThresholds = ({int dangerDays, int warningDays});
const defaultThresholds = (
  dangerDays: NotificationSettings.defaultDangerDays,
  warningDays: NotificationSettings.defaultWarningDays,
);

/// One thing in a fridge, freezer or pantry.
class FoodItem {
  const FoodItem({
    required this.id,
    required this.name,
    required this.amount,
    required this.category,
    required this.productCategory,
    required this.productType,
    required this.storage,
    required this.bestBefore,
    this.subcategory,
    this.addedOn,
    this.openedOn,
    this.openedExpiresOn,
  });

  final String id;
  final String name;

  /// What's there, as shown to the user: "500 g", "6 eggs".
  final String amount;

  /// The app's own grouping, for the filter chips and card colours.
  final FoodCategory category;

  /// The backend's product category and type, as seeded by its DbInitializer:
  /// "Dairy & Eggs" / "Milk (plain or flavored)".
  final String productCategory;
  final String productType;

  /// What the user calls it within its type, such as "Gouda", if anything.
  final String? subcategory;
  final StorageLocation storage;

  /// The date printed on the pack.
  final DateTime bestBefore;

  /// The day it was added, if known.
  final DateTime? addedOn;
  final DateTime? openedOn;

  /// The earlier date it must be eaten by once opened.
  final DateTime? openedExpiresOn;

  /// The same item under a new [id].
  FoodItem withId(String id) => FoodItem(
    id: id,
    name: name,
    amount: amount,
    category: category,
    productCategory: productCategory,
    productType: productType,
    subcategory: subcategory,
    storage: storage,
    bestBefore: bestBefore,
    openedOn: openedOn,
    openedExpiresOn: openedExpiresOn,
  );

  IconData get icon =>
      FoodIcons.forType(category: productCategory, type: productType);

  String get imagePath =>
      FoodImages.path(category: productCategory, type: productType);

  bool get isOpened => openedOn != null;

  /// Frozen food isn't opened; it's moved out of the freezer first.
  bool get canBeOpened => !isOpened && storage != StorageLocation.freezer;

  DateTime get expiresOn => openedExpiresOn ?? bestBefore;

  /// Whether its whole shelf life, from [addedOn] to [expiresOn], is no longer
  /// than [warningDays], so a warning that far ahead would come the day it is
  /// added.
  bool skipsWarning(int warningDays) =>
      addedOn != null &&
      _dateOnly(expiresOn).difference(_dateOnly(addedOn!)).inDays <=
          warningDays;

  /// Whole days from [today] until [expiresOn]: 0 on the day, negative after.
  int daysLeft(DateTime today) =>
      _dateOnly(expiresOn).difference(_dateOnly(today)).inDays;

  /// This item, opened [today]: it now has to be eaten within its category's
  /// shelf life once open, or by its printed date if that comes first.
  FoodItem opened(DateTime today) {
    final day = DateTime(today.year, today.month, today.day);
    final eatBy = DateTime(
      day.year,
      day.month,
      day.day + _openedShelfLifeDays[category]!,
    );
    return FoodItem(
      id: id,
      name: name,
      amount: amount,
      category: category,
      productCategory: productCategory,
      productType: productType,
      subcategory: subcategory,
      storage: storage,
      bestBefore: bestBefore,
      addedOn: addedOn,
      openedOn: day,
      openedExpiresOn: eatBy.isBefore(bestBefore) ? eatBy : bestBefore,
    );
  }

  // TODO: replace with the user's Expiry Defaults (Figma node 117:194) once
  // that screen exists.
  static const _openedShelfLifeDays = {
    FoodCategory.meat: 2,
    FoodCategory.fish: 1,
    FoodCategory.dairy: 4,
    FoodCategory.veg: 3,
    FoodCategory.eggs: 7,
    FoodCategory.other: 5,
  };

  ExpiryUrgency urgency(
    DateTime today, [
    ExpiryThresholds t = defaultThresholds,
  ]) => switch (daysLeft(today)) {
    final d when d <= t.dangerDays => ExpiryUrgency.soon,
    final d when d <= t.warningDays => ExpiryUrgency.upcoming,
    _ => ExpiryUrgency.later,
  };

  bool isExpired(DateTime today) => daysLeft(today) < 0;

  /// This item in [to], keeping there until [keepsUntil] if that is known,
  /// opened or not.
  FoodItem movedTo(StorageLocation to, {DateTime? keepsUntil}) => FoodItem(
    id: id,
    name: name,
    amount: amount,
    category: category,
    productCategory: productCategory,
    productType: productType,
    subcategory: subcategory,
    storage: to,
    bestBefore: keepsUntil ?? bestBefore,
    addedOn: addedOn,
    openedOn: openedOn,
    openedExpiresOn: openedOn == null ? null : keepsUntil ?? openedExpiresOn,
  );

  // UTC, so a daylight saving change can't make a day 23 hours long.
  static DateTime _dateOnly(DateTime d) => DateTime.utc(d.year, d.month, d.day);
}
