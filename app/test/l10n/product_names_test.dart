import 'dart:convert';
import 'dart:io';

import 'package:app/l10n/generated/app_localizations.dart';
import 'package:app/l10n/product_names.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final catalogue = {
    for (final category in (jsonDecode(
      File('assets/data/foodkeeper.json').readAsStringSync(),
    ) as List<dynamic>).cast<Map<String, dynamic>>())
      category['name'] as String: [
        for (final type
            in (category['types'] as List<dynamic>)
                .cast<Map<String, dynamic>>())
          type['name'] as String,
      ],
  };

  // A type added to the catalogue would otherwise show in English.
  for (final locale in AppLocalizations.supportedLocales) {
    if (locale.languageCode == 'en') continue;
    test('$locale names every category and type of the catalogue', () {
      final file = File(
        'assets/data/product_names/${locale.languageCode}.json',
      );
      final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      final names = ProductNames.fromJson(json);
      final types = json['types'] as Map<String, dynamic>;
      for (final MapEntry(key: category, value: typeNames)
          in catalogue.entries) {
        expect(
          (json['categories'] as Map<String, dynamic>).keys,
          contains(category),
        );
        expect(names.category(category), isNotEmpty);
        final translated = (types[category] as Map<String, dynamic>?) ?? {};
        expect(
          typeNames.where((t) => !translated.containsKey(t)),
          isEmpty,
          reason: 'untranslated in $category',
        );
        expect(
          translated.keys.where((t) => !typeNames.contains(t)),
          isEmpty,
          reason: 'not in the catalogue under $category',
        );
        for (final type in typeNames) {
          expect(names.type(category, type), isNotEmpty);
        }
      }
    });
  }

  test('a name without a translation shows as it is', () {
    final names = ProductNames.fromJson({
      'categories': {'Dairy & Eggs': 'Mejeri og æg'},
      'types': {
        'Dairy & Eggs': {'Butter': 'Smør'},
      },
    });
    expect(names.category('Dairy & Eggs'), 'Mejeri og æg');
    expect(names.type('Dairy & Eggs', 'Butter'), 'Smør');
    expect(names.type('Dairy & Eggs', 'My own cheese'), 'My own cheese');
    expect(names.type('Bakery', 'Butter'), 'Butter');
    expect(names.category('Snacks'), 'Snacks');
  });

  group('loading', () {
    const assets = 'flutter/assets';
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    tearDown(() => messenger.setMockMessageHandler(assets, null));

    test('reads the language\'s file', () async {
      final names = await ProductNames.delegate.load(const Locale('da'));
      expect(names.category('Bakery'), 'Bageri');
    });

    test('an unreadable file shows the names in English', () async {
      for (final content in ['not json', '[]', '{"types": {"Bakery": 1}}']) {
        messenger.setMockMessageHandler(
          assets,
          (_) async => ByteData.sublistView(utf8.encode(content)),
        );
        final names = await ProductNames.delegate.load(const Locale('da'));
        expect(names.category('Bakery'), 'Bakery', reason: content);
      }
    });
  });
}
