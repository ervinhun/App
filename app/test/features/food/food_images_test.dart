import 'dart:convert';
import 'dart:io';

import 'package:app/features/food/domain/food_images.dart';
import 'package:flutter_test/flutter_test.dart';

import 'food_icons_test.dart' show seeded;

/// assets/images/food/manifest.json: category → type → file name.
final Map<String, Map<String, String>> manifest =
    (jsonDecode(
      File('${FoodImages.directory}/manifest.json').readAsStringSync(),
    ) as Map<String, dynamic>).map(
      (category, types) =>
          MapEntry(category, Map<String, String>.from(types as Map)),
    );

void main() {
  test('every photo in the manifest is found by its category and type', () {
    manifest.forEach((category, types) {
      types.forEach((type, file) {
        expect(
          FoodImages.path(category: category, type: type),
          '${FoodImages.directory}/$file',
          reason: '$category / $type',
        );
        expect(File('${FoodImages.directory}/$file').existsSync(), isTrue);
      });
    });
  });

  test('all but a few seeded types have a photo', () {
    final withPhoto = [
      for (final MapEntry(key: category, value: types) in seeded.entries)
        for (final type in types)
          if (File(FoodImages.path(category: category, type: type))
              .existsSync())
            type,
    ];
    expect(withPhoto, hasLength(631));
  });

  test('every seeded category has its badge art', () {
    for (final category in seeded.keys) {
      final art = FoodImages.categoryArt(category);
      expect(art, isNotNull, reason: category);
      expect(File(art!).existsSync(), isTrue, reason: art);
    }
    expect(FoodImages.categoryArt('My own category'), isNull);
  });

  test('long names are cut at 80 characters, without a trailing dash', () {
    expect(
      FoodImages.path(
        category: 'Canned & Jarred',
        type:
            'Canned goods (high acid (such as juices, fruit, pickles, '
            'sauerkraut, tomato soup, and foods in vinegar-based sauce))',
      ),
      'assets/images/food/canned-jarred_canned-goods-high-acid-such-as-juices-'
      'fruit-pickles-sauerkraut-tom.webp',
    );
  });

  test('accented letters become dashes, as the generator does', () {
    expect(
      FoodImages.path(
        category: 'Sauces & Condiments',
        type: 'Beef broth/stock/consommé (commercially produced)',
      ),
      'assets/images/food/sauces-condiments_beef-broth-stock-consomm-'
      'commercially-produced.webp',
    );
  });
}
