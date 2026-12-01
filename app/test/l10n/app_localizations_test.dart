import 'package:app/features/dashboard/presentation/widgets/food_filters.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Messages that pick their text by an enum value's name return '' for a
  // name the .arb doesn't list, which the compiler can't catch.
  for (final locale in AppLocalizations.supportedLocales) {
    test('$locale has text for each storage location and filter', () {
      final l10n = lookupAppLocalizations(locale);
      for (final storage in StorageLocation.values) {
        expect(l10n.storage(storage.name), isNotEmpty);
        expect(l10n.addFoodAddTo(storage.name), isNotEmpty);
        expect(l10n.addFoodTypeNotKeptIn(storage.name, 'Milk'), isNotEmpty);
        expect(l10n.typePickerKeepsIn(storage.name), isNotEmpty);
      }
      for (final filter in FoodFilter.values) {
        expect(l10n.dashboardFilter(filter.name), isNotEmpty);
      }
    });
  }

  test('English plurals', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(l10n.foodDaysLeft(1), '1 day');
    expect(l10n.foodDaysLeft(5), '5 days');
    expect(l10n.typePickerTypeCount(1), '1 type');
  });
}
