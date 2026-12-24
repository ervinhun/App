import 'package:app/core/auth/token_storage.dart';
import 'package:app/core/storage/hint_storage.dart';
import 'package:app/core/sync/connectivity.dart';
import 'package:app/core/api/api_client.dart';
import 'package:app/core/router/add_food_requests.dart';
import 'package:app/core/router/expiring_requests.dart';
import 'package:app/core/widgets/loading_screen.dart';
import 'package:app/features/auth/data/google_auth.dart';
import 'package:app/features/dashboard/presentation/dashboard_screen.dart';
import 'package:app/features/food/data/items_remote.dart';
import 'package:app/features/food/data/product_catalog_api.dart';
import 'package:app/features/dashboard/presentation/widgets/food_filters.dart';
import 'package:app/features/food/data/sample_food.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/food/domain/product_type.dart';
import 'package:app/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/db/test_database.dart';
import '../../core/storage/fake_hint_storage.dart';
import '../auth/fakes.dart';
import '../fridges/fakes.dart';

void main() {
  final today = DateTime.now();
  DateTime day(int offset) =>
      DateTime(today.year, today.month, today.day + offset);

  final items = [
    FoodItem(
      id: 'milk',
      name: 'Whole milk',
      amount: '1 litre',
      category: FoodCategory.dairy,
      productCategory: 'Dairy & Eggs',
      productType: 'Milk (plain or flavored)',
      storage: StorageLocation.fridge,
      bestBefore: day(5),
      openedOn: day(-1),
      openedExpiresOn: day(1),
    ),
    FoodItem(
      id: 'chicken',
      name: 'Chicken breasts',
      amount: '500 g',
      category: FoodCategory.meat,
      productCategory: 'Poultry',
      productType: 'Chicken parts (breast halves, boneless)',
      storage: StorageLocation.fridge,
      bestBefore: day(0),
    ),
    FoodItem(
      id: 'eggs',
      name: 'Free-range eggs',
      amount: '6 eggs',
      category: FoodCategory.eggs,
      productCategory: 'Dairy & Eggs',
      productType: 'Eggs (in shell)',
      storage: StorageLocation.fridge,
      bestBefore: day(11),
    ),
    FoodItem(
      id: 'peas',
      name: 'Frozen peas',
      amount: '900 g',
      category: FoodCategory.veg,
      productCategory: 'Frozen',
      productType: 'Vegetables',
      storage: StorageLocation.freezer,
      bestBefore: day(120),
    ),
  ];

  /// The swipe tip is already done unless [hints] says otherwise, so most
  /// tests see the plain list.
  Future<void> pumpDashboard(
    WidgetTester tester, {
    HintStorage? hints,
    List<FoodItem>? food,
    FakeFridgesApi? fridges,
    FakeLastSpace? lastSpace,
    bool online = true,
    bool settle = true,
  }) async {
    tester.view.physicalSize = const Size(430, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          inMemoryDatabase(),
          tokenStorageProvider.overrideWithValue(FakeTokenStorage('jwt')),
          authClientProvider.overrideWithValue(FakeAuthClient()),
          googleAuthProvider.overrideWithValue(FakeGoogleAuth()),
          initialFoodProvider.overrideWithValue(food ?? items),
          ...fridgeOverrides(fridges, lastSpace),
          hintStorageProvider.overrideWithValue(
            hints ?? FakeHintStorage(swipeDone: true),
          ),
          productTypesProvider.overrideWith(
            (ref) => Stream.value(const [
              ProductType(
                id: 'eggs',
                name: 'Eggs (in shell)',
                category: 'Dairy & Eggs',
                defaultExpiryDays: 21,
                fridgeExpiryDays: 21,
                freezerExpiryDays: 300,
              ),
            ]),
          ),
          networkAvailableProvider.overrideWith((ref) => Stream.value(online)),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: DashboardScreen(),
        ),
      ),
    );
    if (settle) await tester.pumpAndSettle();
  }

  Future<void> openFilters(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Sort and filter'));
    await tester.pumpAndSettle();
  }

  /// Picks [options] in the open sheet, e.g. 'Dairy' or 'Name', then Show.
  Future<void> choose(WidgetTester tester, List<String> options) async {
    for (final option in options) {
      await tester.tap(find.text(option));
      await tester.pump();
    }
    await tester.tap(find.textContaining(RegExp(r'^Show \d')));
    await tester.pumpAndSettle();
  }

  /// The count on a filter tile in the open sheet.
  String countOn(WidgetTester tester, String filter) {
    final tile = find.ancestor(
      of: find.text(filter),
      matching: find.byType(InkWell),
    );
    return tester
        .widgetList<Text>(
          find.descendant(of: tile, matching: find.byType(Text)),
        )
        .map((text) => text.data)
        .firstWhere((data) => int.tryParse(data ?? '') != null)!;
  }

  SemanticsNode filtersButton(WidgetTester tester) => tester.getSemantics(
    find.descendant(
      of: find.byTooltip('Sort and filter'),
      matching: find.byType(InkWell),
    ),
  );

  /// Whether the button says the list is sorted or filtered differently.
  Matcher filtering(bool on) => isSemantics(isButton: true, isSelected: on);

  List<double> topsOf(WidgetTester tester, List<String> names) => [
    for (final name in names) tester.getTopLeft(find.text(name)).dy,
  ];

  // The expiry sticker on opened food, e.g. "8 Nov → 4 Nov".
  final stickers = find.textContaining('→');
  final tip = find.textContaining('swipe a card', findRichText: true);

  testWidgets('shows the loading screen until the food is read', (
    tester,
  ) async {
    await pumpDashboard(tester, settle: false);

    expect(find.byType(LoadingScreen), findsOneWidget);
    expect(find.text('Nothing in here yet.'), findsNothing);

    await tester.pumpAndSettle();
    expect(find.byType(LoadingScreen), findsNothing);
    expect(find.text('Chicken breasts'), findsOneWidget);
  });

  testWidgets('offline, says changes still count', (tester) async {
    await pumpDashboard(tester, online: false);

    expect(find.textContaining("You're offline"), findsOneWidget);

    // Marked opened: saved on the phone, waiting for the backend.
    await tester.drag(find.text('Chicken breasts'), const Offset(300, 0));
    await tester.pumpAndSettle();
    expect(find.textContaining('1 change is waiting'), findsOneWidget);
  });

  testWidgets('online, shows no offline banner', (tester) async {
    await pumpDashboard(tester);

    expect(find.textContaining("You're offline"), findsNothing);
  });

  testWidgets('lists the fridge, soonest to expire first', (tester) async {
    await pumpDashboard(tester);

    expect(find.text('Frozen peas'), findsNothing);
    final names = ['Chicken breasts', 'Whole milk', 'Free-range eggs'];
    final tops = [for (final n in names) tester.getTopLeft(find.text(n)).dy];
    expect(tops, orderedEquals([...tops]..sort()));

    expect(find.text('Today'), findsOneWidget);
    expect(find.text('11 days'), findsOneWidget);

    await openFilters(tester);
    expect(countOn(tester, 'Dairy & Eggs'), '2');
    expect(countOn(tester, 'Poultry'), '1');
    expect(find.text('Frozen'), findsNothing, reason: 'in the freezer');
    expect(find.text('Show 3 foods'), findsOneWidget);
  });

  testWidgets('filters from the sheet, by search and by storage', (
    tester,
  ) async {
    await pumpDashboard(tester);
    expect(filtersButton(tester), filtering(false));

    await openFilters(tester);
    await choose(tester, ['Dairy & Eggs']);
    expect(find.text('Chicken breasts'), findsNothing);
    expect(find.text('Whole milk'), findsOneWidget);
    expect(find.text('Free-range eggs'), findsOneWidget);
    expect(filtersButton(tester), filtering(true));

    // Tapping the chosen category again shows everything.
    await openFilters(tester);
    expect(find.text('Show 2 foods'), findsOneWidget);
    await choose(tester, ['Dairy & Eggs']);
    expect(find.text('Chicken breasts'), findsOneWidget);
    expect(filtersButton(tester), filtering(false));
    await tester.enterText(find.byType(TextField), 'EGG');
    await tester.pumpAndSettle();
    expect(find.text('Free-range eggs'), findsOneWidget);
    expect(find.text('Whole milk'), findsNothing);

    await tester.enterText(find.byType(TextField), '');
    await tester.tap(find.text('Freezer'));
    await tester.pumpAndSettle();
    expect(find.text('Frozen peas'), findsOneWidget);
    expect(find.text('Whole milk'), findsNothing);
    await openFilters(tester);
    expect(countOn(tester, 'Frozen'), '1');
    expect(find.text('Dairy & Eggs'), findsNothing);
  });

  testWidgets('sorts by name, and Reset goes back to expiry', (tester) async {
    await pumpDashboard(tester);
    const byName = ['Chicken breasts', 'Free-range eggs', 'Whole milk'];

    await openFilters(tester);
    await choose(tester, ['Name']);
    final tops = topsOf(tester, byName);
    expect(tops, orderedEquals([...tops]..sort()));
    expect(filtersButton(tester), filtering(true));

    await openFilters(tester);
    await choose(tester, ['Dairy & Eggs', 'Reset']);
    expect(find.text('Free-range eggs'), findsOneWidget, reason: 'All again');
    final byExpiry = topsOf(tester, [
      'Chicken breasts',
      'Whole milk',
      'Free-range eggs',
    ]);
    expect(byExpiry, orderedEquals([...byExpiry]..sort()));
    expect(filtersButton(tester), filtering(false));
  });

  testWidgets('tapping the chosen sort again reverses it', (tester) async {
    await pumpDashboard(tester);

    await openFilters(tester);
    expect(find.text('Soonest first'), findsOneWidget);
    await tester.tap(find.text('Expiry date'));
    await tester.pump();
    expect(find.text('Latest first'), findsOneWidget);
    await choose(tester, []);

    final tops = topsOf(tester, [
      'Free-range eggs',
      'Whole milk',
      'Chicken breasts',
    ]);
    expect(tops, orderedEquals([...tops]..sort()));
    expect(filtersButton(tester), filtering(true));

    await openFilters(tester);
    await tester.tap(find.text('Name'));
    await tester.pump();
    expect(find.byIcon(LucideIcons.arrowDownAZ), findsOneWidget);
    await tester.tap(find.text('Name'));
    await tester.pump();
    expect(find.byIcon(LucideIcons.arrowDownZA), findsOneWidget);
    expect(find.byIcon(LucideIcons.arrowDownAZ), findsNothing);
    await choose(tester, []);
    final zToA = topsOf(tester, [
      'Whole milk',
      'Free-range eggs',
      'Chicken breasts',
    ]);
    expect(zToA, orderedEquals([...zToA]..sort()));
  });

  testWidgets('a sort applies at once; a category only with Show', (
    tester,
  ) async {
    await pumpDashboard(tester);

    await openFilters(tester);
    await tester.tap(find.text('Name'));
    await tester.tap(find.text('Dairy & Eggs'));
    await tester.pump();
    await tester.tapAt(const Offset(200, 20));
    await tester.pumpAndSettle();

    final byName = topsOf(tester, [
      'Chicken breasts',
      'Free-range eggs',
      'Whole milk',
    ]);
    expect(byName, orderedEquals([...byName]..sort()));
  });

  testWidgets('Reset applies at once, the category too', (tester) async {
    await pumpDashboard(tester);
    await openFilters(tester);
    await choose(tester, ['Name', 'Dairy & Eggs']);
    expect(find.text('Chicken breasts'), findsNothing);

    await openFilters(tester);
    await tester.tap(find.text('Reset'));
    await tester.pump();
    await tester.tapAt(const Offset(200, 20));
    await tester.pumpAndSettle();

    expect(find.text('Chicken breasts'), findsOneWidget);
    expect(filtersButton(tester), filtering(false));
  });

  testWidgets('a tapped reminder shows the storage with the soonest food', (
    tester,
  ) async {
    await pumpDashboard(tester);
    await tester.tap(find.text('Freezer'));
    await tester.pumpAndSettle();
    await openFilters(tester);
    await choose(tester, ['Name']);

    // What NotificationsBootstrap does when a reminder is tapped.
    ProviderScope.containerOf(tester.element(find.byType(DashboardScreen)))
        .read(expiringRequestsProvider.notifier)
        .request();
    await tester.pumpAndSettle();

    expect(find.text('Frozen peas'), findsNothing);
    final byExpiry = topsOf(tester, [
      'Chicken breasts',
      'Whole milk',
      'Free-range eggs',
    ]);
    expect(byExpiry, orderedEquals([...byExpiry]..sort()));
    expect(filtersButton(tester), filtering(false));
  });

  test('offers the six categories with the most food, and the chosen one', () {
    final counts = {
      for (final (i, category) in 'ABCDEFGH'.split('').indexed) category: i,
    };

    expect(topCategories(counts), ['H', 'G', 'F', 'E', 'D', 'C']);
    expect(topCategories(counts, selected: 'B'), [
      'H',
      'G',
      'F',
      'E',
      'D',
      'B',
    ]);
    // A has none.
    expect(topCategories({'A': 0, 'B': 2}), ['B']);
  });

  test('recently added either way round keeps unknown dates last', () {
    FoodItem added(String id, DateTime? on) => FoodItem(
      id: id,
      name: id,
      amount: '',
      category: FoodCategory.other,
      productCategory: '',
      productType: '',
      storage: StorageLocation.fridge,
      bestBefore: day(5),
      addedOn: on,
    );
    final items = [
      added('unknown', null),
      added('old', day(-9)),
      added('new', day(-1)),
    ];
    List<String> sorted(bool reversed) => [
      for (final item in [
        ...items,
      ]..sort((by: FoodSort.added, reversed: reversed).compare))
        item.id,
    ];

    expect(sorted(false), ['new', 'old', 'unknown']);
    expect(sorted(true), ['old', 'new', 'unknown']);
  });

  testWidgets('the search field fills its height', (tester) async {
    await pumpDashboard(tester);

    // The filled, bordered box InputDecorator draws, not the space it is
    // given: a dense field draws a thin box inside a tall one.
    final box = find.byWidgetPredicate(
      (widget) => widget.runtimeType.toString() == '_BorderContainer',
    );
    expect(tester.getSize(box).height, 44);
  });

  testWidgets('switches to the grid view', (tester) async {
    await pumpDashboard(tester);
    final listWidth = tester.getSize(find.text('Whole milk')).width;

    await tester.tap(find.byTooltip('Grid view'));
    await tester.pumpAndSettle();

    final milk = tester.getTopLeft(find.text('Whole milk'));
    final chicken = tester.getTopLeft(find.text('Chicken breasts'));
    expect(milk.dy, chicken.dy, reason: 'side by side in one row');
    expect(tester.getSize(find.text('Whole milk')).width, listWidth);
  });

  testWidgets('long expiry values stay inside the card', (tester) async {
    await pumpDashboard(tester);
    await tester.tap(find.text('Freezer'));
    await tester.pumpAndSettle();

    // 430 wide screen - 22 page padding - 12 card padding.
    expect(tester.getRect(find.text('120 days')).right, lessThanOrEqualTo(396));
  });

  group('swiping', () {
    testWidgets('right marks unopened food opened, with undo', (tester) async {
      await pumpDashboard(tester);
      expect(stickers, findsOneWidget, reason: 'only the milk is open');

      await tester.drag(find.text('Chicken breasts'), const Offset(300, 0));
      await tester.pumpAndSettle();

      expect(find.text('Chicken breasts'), findsOneWidget);
      expect(stickers, findsNWidgets(2));
      expect(
        find.textContaining('Chicken breasts opened · eat by'),
        findsOneWidget,
      );

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(stickers, findsOneWidget);
    });

    testWidgets('right does nothing to food that is already open', (
      tester,
    ) async {
      await pumpDashboard(tester);

      await tester.drag(find.text('Whole milk'), const Offset(300, 0));
      await tester.pumpAndSettle();

      expect(find.text('Whole milk'), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('left removes food, and undo puts it back', (tester) async {
      await pumpDashboard(tester);

      await tester.drag(find.text('Whole milk'), const Offset(-300, 0));
      await tester.pumpAndSettle();

      expect(find.text('Whole milk'), findsNothing);
      expect(find.text('Whole milk removed'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(find.text('Whole milk'), findsOneWidget);
    });

    testWidgets('the label shows only once letting go would act', (
      tester,
    ) async {
      await pumpDashboard(tester);
      final card = find.text('Whole milk');

      final gesture = await tester.startGesture(tester.getCenter(card));
      // Past the touch slop first, so the drag has started.
      await gesture.moveBy(const Offset(-20, 0));
      await tester.pump();
      await gesture.moveBy(const Offset(-40, 0));
      await tester.pump();
      expect(find.byIcon(LucideIcons.trash), findsOneWidget);
      expect(find.text('Remove'), findsNothing);

      await gesture.moveBy(const Offset(-140, 0));
      await tester.pump();
      expect(find.text('Remove'), findsOneWidget);

      // Back under the threshold: letting go now does nothing.
      await gesture.moveBy(const Offset(160, 0));
      await tester.pump();
      expect(find.text('Remove'), findsNothing);
      await gesture.up();
      await tester.pumpAndSettle();
      expect(card, findsOneWidget);
    });

    testWidgets('screen readers get the same actions', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpDashboard(tester);

      final chicken = tester.getSemantics(find.text('Chicken breasts'));
      expect(
        chicken,
        isSemantics(
          customActions: [
            const CustomSemanticsAction(label: 'Mark opened'),
            const CustomSemanticsAction(label: 'Remove'),
          ],
        ),
      );
      semantics.dispose();
    });
  });

  group('swipe tip', () {
    testWidgets('shows until closed, and stays closed', (tester) async {
      final hints = FakeHintStorage();
      await pumpDashboard(tester, hints: hints);
      expect(tip, findsOneWidget);

      await tester.tap(find.byTooltip('Close tip'));
      await tester.pumpAndSettle();
      expect(tip, findsNothing);
      expect(hints.swipeDone, isTrue);

      await tester.pumpWidget(const SizedBox());
      await pumpDashboard(tester, hints: hints);
      expect(tip, findsNothing);
    });

    testWidgets('goes away after the first swipe', (tester) async {
      final hints = FakeHintStorage();
      await pumpDashboard(tester, hints: hints);

      await tester.drag(find.text('Free-range eggs'), const Offset(300, 0));
      await tester.pumpAndSettle();

      expect(tip, findsNothing);
      expect(hints.swipeDone, isTrue);
    });

    testWidgets('the top card peeks once to show what is underneath', (
      tester,
    ) async {
      await pumpDashboard(tester, hints: FakeHintStorage(), settle: false);
      await tester.pump(); // The fridge spaces load first.
      // In steps, as the food takes a few frames to read.
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(
        find.byIcon(LucideIcons.trash),
        findsOneWidget,
        reason: 'nudged left',
      );

      await tester.pumpAndSettle();
      expect(
        find.byIcon(LucideIcons.trash),
        findsNothing,
        reason: 'back in place',
      );
    });

    testWidgets('no peek once the user knows how to swipe', (tester) async {
      await pumpDashboard(tester, settle: false);
      for (var i = 0; i < 4; i++) {
        await tester.pump(); // The fridge spaces load first.
      }

      await tester.pump(const Duration(milliseconds: 1000));
      expect(find.byIcon(LucideIcons.trash), findsNothing);
      await tester.pumpAndSettle();
    });
  });

  double top(WidgetTester tester, String text) =>
      tester.getTopLeft(find.text(text).first).dy;

  Future<void> switchTo(WidgetTester tester, String from, String to) async {
    await tester.tap(find.text(from).first);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, to));
    await tester.pumpAndSettle();
  }

  group('fridge spaces', () {
    final office = fakeSpace(
      id: 'office',
      name: 'Office',
      storages: [StorageLocation.fridge],
      names: {StorageLocation.fridge: 'Office fridge'},
      createdAt: DateTime(2027), // After Home: Home is the user's first.
    );

    testWidgets('opens on the last one, by name; switching is remembered', (
      tester,
    ) async {
      final last = FakeLastSpace('office');
      await pumpDashboard(
        tester,
        fridges: FakeFridgesApi([fakeSpace(), office]),
        lastSpace: last,
      );
      expect(find.text('Office'), findsOneWidget);
      expect(find.text('Office fridge'), findsOneWidget); // Its own tabs.
      expect(find.text('Freezer'), findsNothing);

      await switchTo(tester, 'Office', 'Home');
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Freezer'), findsOneWidget);
      expect(last.id, 'home');
    });

    testWidgets('the sync follows the space shown', (tester) async {
      await pumpDashboard(
        tester,
        fridges: FakeFridgesApi([office, fakeSpace()]),
      );
      final container = ProviderScope.containerOf(
        tester.element(find.byType(DashboardScreen)),
      );
      expect(container.read(selectedFridgeProvider), 'home');

      await switchTo(tester, 'Home', 'Office');
      expect(container.read(selectedFridgeProvider), 'office');
    });

    testWidgets('without one: create it, with what is in it', (tester) async {
      final api = FakeFridgesApi([]);
      await pumpDashboard(tester, fridges: api);
      expect(find.text('Whole milk'), findsNothing);

      await tester.tap(find.text('Create a fridge space'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(find.text('Please fill this in.'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Summer house');
      await tester.tap(find.widgetWithText(FilterChip, 'Pantry'));
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(api.created.single.$2, [
        StorageLocation.fridge,
        StorageLocation.freezer,
      ]);
      expect(find.text('Summer house'), findsOneWidget);
      expect(find.text('Pantry'), findsNothing);
    });

    testWidgets('cancelling a join goes back to the list', (tester) async {
      await pumpDashboard(tester);
      await tester.tap(find.text('Home').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Join with an invite code'));
      await tester.pumpAndSettle();

      await tester.tapAt(const Offset(10, 10)); // Outside the sheet.
      await tester.pumpAndSettle();
      expect(find.text('Join a fridge space'), findsNothing);
      expect(find.text('Join with an invite code'), findsOneWidget);
    });

    testWidgets('without one: join, after a wrong code', (tester) async {
      final api = FakeFridgesApi([])
        ..joinError = ApiException('No fridge has this invite code.');
      await pumpDashboard(tester, fridges: api);

      await tester.tap(find.text('Join with an invite code'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'WRONG');
      await tester.tap(find.text('Join'));
      await tester.pumpAndSettle();
      expect(find.text('No fridge has this invite code.'), findsOneWidget);

      api.joinError = null;
      await tester.tap(find.text('Join'));
      await tester.pumpAndSettle();
      expect(api.joined, ['WRONG']);
      expect(find.text('Office'), findsOneWidget);
    });

    testWidgets('owners see the invite code, and can make a new one', (
      tester,
    ) async {
      await pumpDashboard(tester);
      await tester.tap(find.text('Home').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Invite people to Home'));
      await tester.pumpAndSettle();
      expect(find.text('ABCD2345'), findsOneWidget);

      await tester.tap(find.text('Copy code'));
      await tester.pumpAndSettle();
      expect(find.text('Copied'), findsOneWidget);

      await tester.tap(find.text('Make a new code'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Make new code'));
      await tester.pumpAndSettle();
      expect(find.text('NEWCODE9'), findsOneWidget);
    });

    testWidgets('members get no invite code', (tester) async {
      await pumpDashboard(
        tester,
        fridges: FakeFridgesApi([fakeSpace(isOwner: false)]),
      );
      await tester.tap(find.text('Home').first);
      await tester.pumpAndSettle();
      expect(find.textContaining('Invite people'), findsNothing);
    });

    testWidgets('a failed load still shows the food; the switcher retries', (
      tester,
    ) async {
      final api = FakeFridgesApi()..loadError = ApiException('Offline.');
      await pumpDashboard(tester, fridges: api);
      expect(find.text('Whole milk'), findsOneWidget);
      expect(find.text('My food'), findsOneWidget);

      api.loadError = null;
      await tester.tap(find.text('My food'));
      await tester.pumpAndSettle();
      expect(find.text('Home'), findsOneWidget);
    });

    testWidgets("members who may not put food in can't add it", (tester) async {
      await pumpDashboard(
        tester,
        fridges: FakeFridgesApi([fakeSpace(canPut: false)]),
      );
      expect(find.text('Whole milk'), findsOneWidget);

      ProviderScope.containerOf(tester.element(find.byType(DashboardScreen)))
          .read(addFoodRequestsProvider.notifier)
          .request();
      await tester.pumpAndSettle();
      expect(find.text("You can't add food to Home."), findsOneWidget);
    });
  });

  group('sections', () {
    final expired = [
      for (final (id, days) in [('Old yoghurt', 1), ('Old ham', 3)])
        FoodItem(
          id: id,
          name: id,
          amount: '1 pack',
          category: FoodCategory.dairy,
          productCategory: 'Dairy & Eggs',
          productType: 'Yogurt',
          storage: StorageLocation.fridge,
          bestBefore: day(-days),
        ),
    ];

    testWidgets('expired, first dibs, fine for a while; empty ones hidden', (
      tester,
    ) async {
      await pumpDashboard(tester, food: [...items, ...expired]);
      final order = [
        'Expired', 'Old ham', 'First dibs', 'Chicken breasts', //
        'Whole milk', 'Fine for a while', 'Free-range eggs',
      ];
      final tops = [for (final text in order) top(tester, text)];
      expect(tops, orderedEquals([...tops]..sort()));
    });

    testWidgets('Remove all takes out the expired food, with undo', (
      tester,
    ) async {
      await pumpDashboard(tester, food: [...items, ...expired]);
      await tester.tap(find.text('Remove all'));
      await tester.pumpAndSettle();
      expect(find.text('Expired'), findsNothing);
      expect(find.text('Whole milk'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(find.text('Old ham'), findsOneWidget);
    });

    testWidgets("follow the space's notification settings", (tester) async {
      final api = FakeFridgesApi()
        ..thresholds = (dangerDays: 0, warningDays: 12);
      await pumpDashboard(tester, fridges: api);
      // Within the 12 day warning, so the eggs need eating soon too.
      expect(find.text('Fine for a while'), findsNothing);
      expect(find.text('First dibs'), findsOneWidget);
    });
  });

  testWidgets('tapping a card shows its details, and moves it', (tester) async {
    await pumpDashboard(tester);
    await tester.tap(find.text('Free-range eggs'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Eggs (in shell)', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('Mark opened'), findsOneWidget);
    // Eggs keep in the fridge and freezer, not in the pantry.
    expect(find.text('Move to Pantry'), findsNothing);

    await tester.tap(find.text('Move to Freezer'));
    await tester.pumpAndSettle();
    expect(find.text('Free-range eggs'), findsNothing);
    expect(find.text('Free-range eggs moved to Freezer'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Free-range eggs'), findsOneWidget);

    // Opened food can't be opened again.
    await tester.tap(find.text('Whole milk'));
    await tester.pumpAndSettle();
    expect(find.text('Mark opened'), findsNothing);
  });

  testWidgets('frozen food is not opened', (tester) async {
    await pumpDashboard(tester);
    await tester.tap(find.text('Freezer'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Frozen peas'));
    await tester.pumpAndSettle();
    expect(find.text('Mark opened'), findsNothing);
  });

  testWidgets('moved food keeps as long as it does there', (tester) async {
    await pumpDashboard(tester);
    await tester.tap(find.text('Free-range eggs'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Move to Freezer'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Freezer'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Free-range eggs'));
    await tester.pumpAndSettle();
    expect(find.textContaining('in 300 d', findRichText: true), findsOneWidget);
  });

  testWidgets('search also finds the kind of food', (tester) async {
    await pumpDashboard(tester);
    await tester.enterText(find.byType(TextField), 'shell'); // Eggs (in shell)
    await tester.pumpAndSettle();
    expect(find.text('Free-range eggs'), findsOneWidget);
    expect(find.text('Whole milk'), findsNothing);
  });

  testWidgets('an empty storage says so', (tester) async {
    await pumpDashboard(tester);
    await tester.tap(find.text('Pantry'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing in here yet.'), findsOneWidget);
  });
}
