import 'package:app/features/dashboard/presentation/widgets/food_filters.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/l10n/generated/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Messages that pick their text by an enum value's name return '' for a
  // name the .arb doesn't list, which the compiler can't catch.
  for (final locale in AppLocalizations.supportedLocales) {
    test('$locale has text for each storage location and sort', () {
      final l10n = lookupAppLocalizations(locale);
      for (final storage in StorageLocation.values) {
        expect(l10n.storage(storage.name), isNotEmpty);
        expect(l10n.addFoodAddTo(storage.name), isNotEmpty);
        expect(l10n.addFoodTypeNotKeptIn(storage.name, 'Milk'), isNotEmpty);
        expect(l10n.typePickerKeepsIn(storage.name), isNotEmpty);
      }
      for (final sort in FoodSort.values) {
        expect(sort.label(l10n), isNotEmpty);
        expect(sort.detail(l10n), isNotEmpty);
        expect(sort.detail(l10n, reversed: true), isNotEmpty);
      }
    });
  }

  test('English plurals', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(l10n.foodDaysLeft(1), '1 day');
    expect(l10n.foodDaysLeft(5), '5 days');
    expect(l10n.typePickerTypeCount(1), '1 type');
    expect(l10n.filtersShowCount(1), 'Show 1 food');
    expect(l10n.filtersShowCount(3), 'Show 3 foods');
    expect(l10n.offlineChangesWaiting(2), '2 changes are waiting.');
  });
}
