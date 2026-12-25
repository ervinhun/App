import 'package:app/core/api/api_client.dart';
import 'package:app/core/auth/token_storage.dart';
import 'package:app/features/auth/data/google_auth.dart';
import 'package:app/features/fridges/domain/fridge_space.dart';
import 'package:app/features/fridges/presentation/fridges_page.dart';
import 'package:app/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../auth/fakes.dart';
import '../fakes.dart';

void main() {
  Future<void> pumpFridges(
    WidgetTester tester,
    FakeFridgesApi api, {
    Locale locale = const Locale('en'),
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tokenStorageProvider.overrideWithValue(FakeTokenStorage('jwt')),
          authClientProvider.overrideWithValue(FakeAuthClient()),
          googleAuthProvider.overrideWithValue(FakeGoogleAuth()),
          ...fridgeOverrides(api),
        ],
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const FridgesPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openHome(WidgetTester tester) async {
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
  }

  Future<void> confirm(WidgetTester tester, String label) async {
    await tester.tap(
      find.descendant(of: find.byType(AlertDialog), matching: find.text(label)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('lists the fridges and what the user is in each', (tester) async {
    final api = FakeFridgesApi([
      fakeSpace(name: 'Home'),
      fakeSpace(id: 'office', name: 'Office', isOwner: false),
    ]);
    await pumpFridges(tester, api);

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Office'), findsOneWidget);
    expect(find.text('Owner'), findsOneWidget);
    expect(find.text('Member'), findsOneWidget);
  });

  testWidgets('the owner renames the fridge', (tester) async {
    final api = FakeFridgesApi();
    await pumpFridges(tester, api);
    await openHome(tester);

    await tester.tap(find.text('Name'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Flat');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(api.renamed, [('home', 'Flat')]);
    expect(find.text('Flat'), findsWidgets);
  });

  testWidgets('the owner sees the members and removes one', (tester) async {
    final api = FakeFridgesApi();
    await pumpFridges(tester, api);
    await openHome(tester);

    expect(find.text('Anna (you)'), findsOneWidget);
    expect(find.text('Ben'), findsOneWidget);
    // Only Ben can be removed: not the owner, not the signed-in user.
    expect(find.byTooltip('Remove'), findsOneWidget);

    await tester.tap(find.byTooltip('Remove'));
    await tester.pumpAndSettle();
    await confirm(tester, 'Remove');

    expect(api.removed, [('home', 'ben')]);
  });

  testWidgets('the owner limits a member\'s access in time', (tester) async {
    final api = FakeFridgesApi();
    await pumpFridges(tester, api);
    await openHome(tester);

    await tester.tap(find.text('Ben'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Can add food'));
    await tester.pumpAndSettle();
    expect(api.rights.single.$1, 'ben');
    expect(api.rights.single.$2, isFalse); // Can add food: off
    expect(api.rights.single.$3, isTrue);
    expect(api.rights.single.$4, isNull);

    await tester.tap(find.text('Time-limited access'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    final until = api.rights.last.$4!;
    expect(until.isAfter(DateTime.now()), isTrue);
  });

  testWidgets('changing one right keeps the others and the time limit', (
    tester,
  ) async {
    final until = DateTime.now().add(const Duration(days: 30));
    final api = FakeFridgesApi()
      ..people = [
        fakeMember(
          '00000000-0000-0000-0000-000000000001',
          'Anna',
          isOwner: true,
        ),
        fakeMember('ben', 'Ben', canPut: false, expires: until),
      ];
    await pumpFridges(tester, api);
    await openHome(tester);

    await tester.tap(find.text('Ben'));
    await tester.pumpAndSettle();
    expect(tester.widget<Switch>(find.byType(Switch).first).value, isFalse);
    await tester.tap(find.text('Can use and remove food'));
    await tester.pumpAndSettle();

    expect(api.rights.single, ('ben', false, false, until));
  });

  testWidgets('the owner deletes the fridge and lands on the list', (
    tester,
  ) async {
    final api = FakeFridgesApi();
    await pumpFridges(tester, api);
    await openHome(tester);

    await tester.scrollUntilVisible(find.text('Delete fridge space'), 200);
    await tester.tap(find.text('Delete fridge space'));
    await tester.pumpAndSettle();
    await confirm(tester, 'Delete');

    expect(api.deleted, ['home']);
    expect(find.text('Manage fridges'), findsOneWidget);
    expect(find.text('Home'), findsNothing);
  });

  testWidgets('a member can leave but not remove, rename or delete', (
    tester,
  ) async {
    final api = FakeFridgesApi([fakeSpace(isOwner: false)])
      ..people = [
        fakeMember('ben', 'Ben', isOwner: true),
        fakeMember(anna.id, 'Anna'),
      ];
    await pumpFridges(tester, api);
    await openHome(tester);

    expect(find.byTooltip('Remove'), findsNothing);
    expect(find.text('Delete fridge space'), findsNothing);

    await tester.scrollUntilVisible(find.text('Leave fridge space'), 200);
    await tester.tap(find.text('Leave fridge space'));
    await tester.pumpAndSettle();
    await confirm(tester, 'Leave fridge space');

    expect(api.removed, [('home', anna.id)]);
    expect(find.text('Manage fridges'), findsOneWidget);
  });

  testWidgets('a failed rename shows the error and keeps the name', (
    tester,
  ) async {
    final api = _Failing();
    await pumpFridges(tester, api);
    await openHome(tester);

    await tester.tap(find.text('Name'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Flat');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Only the owner can do this.'), findsOneWidget);
  });

  test('every new string is translated', () async {
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    for (final code in ['da', 'hu']) {
      final l = await AppLocalizations.delegate.load(Locale(code));
      for (final (name, text, english) in [
        ('manage', l.fridgesManage, en.fridgesManage),
        ('rename', l.fridgeRenameTitle, en.fridgeRenameTitle),
        ('members', l.fridgeMembers, en.fridgeMembers),
        ('leave', l.fridgeLeave, en.fridgeLeave),
        ('delete', l.fridgeDelete, en.fridgeDelete),
        ('limit', l.fridgeAccessLimited, en.fridgeAccessLimited),
        ('add', l.fridgeCanAdd, en.fridgeCanAdd),
        ('use', l.fridgeCanUse, en.fridgeCanUse),
      ]) {
        expect(text, isNot(english), reason: '$code $name');
      }
    }
  });
}

class _Failing extends FakeFridgesApi {
  @override
  Future<FridgeSpace> rename(String fridgeId, String name) =>
      throw ApiException('Only the owner can do this.');
}
