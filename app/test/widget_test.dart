import 'package:app/core/api/api_client.dart';
import 'package:app/core/device/phone_model.dart';
import 'package:app/core/auth/token_storage.dart';
import 'package:app/core/featureflags/feature_flags.dart';
import 'package:app/core/storage/hint_storage.dart';
import 'package:app/features/auth/data/google_auth.dart';
import 'package:app/features/auth/data/guest_mode.dart';
import 'package:app/features/dashboard/presentation/dashboard_screen.dart';
import 'package:app/features/food/data/food_items_controller.dart';
import 'package:app/features/food/data/product_catalog_api.dart';
import 'package:app/features/food/data/sample_food.dart';
import 'package:app/features/food/presentation/add_food_screen.dart';
import 'package:app/features/notifications/data/background_refresh.dart';
import 'package:app/features/notifications/data/notification_api.dart';
import 'package:app/features/notifications/data/notification_service.dart';
import 'package:app/features/notifications/data/reminders_storage.dart';
import 'package:app/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'core/db/test_database.dart';
import 'core/storage/fake_hint_storage.dart';
import 'features/notifications/fakes.dart';
import 'features/auth/fakes.dart';
import 'features/fridges/fakes.dart';
import 'features/food/food_store_test.dart' show food;

void main() {
  late FakeTokenStorage tokens;
  late FakeAuthClient api;
  late FakeGuestStorage guests;

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          inMemoryDatabase(),
          tokenStorageProvider.overrideWithValue(tokens),
          authClientProvider.overrideWithValue(api),
          signInClientProvider.overrideWithValue(api),
          phoneModelProvider.overrideWith((_) async => 'Pixel 8'),
          googleAuthProvider.overrideWithValue(FakeGoogleAuth()),
          hintStorageProvider.overrideWithValue(FakeHintStorage()),
          guestStorageProvider.overrideWithValue(guests),
          // The app starts empty; this is the food already on the phone.
          initialFoodProvider.overrideWithValue([
            food('chicken', name: 'Chicken breasts'),
          ]),
          productTypesProvider.overrideWith((ref) => Stream.value(const [])),
          notificationServiceProvider.overrideWithValue(
            FakeNotificationService(),
          ),
          backgroundRefreshProvider.overrideWithValue(FakeBackgroundRefresh()),
          remindersStorageProvider.overrideWithValue(FakeRemindersStorage()),
          notificationApiProvider.overrideWithValue(
            FakeNotificationApi(fails: true),
          ),
          ...fridgeOverrides(),
          featureEnabledProvider.overrideWith(
            (ref, feature) => feature == 'emailLogin',
          ),
        ],
        child: const FridgeFriendApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openSettings(WidgetTester tester) async {
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
  }

  /// From the Settings tab: User settings, Sign out, and confirm.
  Future<void> signOut(WidgetTester tester) async {
    await tester.tap(find.text('User settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Sign out'),
      ),
    );
    await tester.pumpAndSettle();
  }

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    tokens = FakeTokenStorage();
    api = FakeAuthClient();
    guests = FakeGuestStorage();
  });

  // The variant sets and resets debugDefaultTargetPlatformOverride; resetting it in
  // tearDown is too late, the binding checks it is unset before tearDown runs.
  final android = TargetPlatformVariant.only(TargetPlatform.android);

  testWidgets('signed out: shows the login screen', (tester) async {
    await pumpApp(tester);

    expect(find.text('Continue with email'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
  }, variant: android);

  testWidgets('stored token: goes straight to the home screen', (tester) async {
    tokens.token = 'jwt';
    await pumpApp(tester);

    expect(find.byType(DashboardScreen), findsOneWidget);
    await openSettings(tester);
    expect(find.text('User settings'), findsOneWidget);
  }, variant: android);

  testWidgets('offline with a stored session: goes straight to home', (
    tester,
  ) async {
    tokens
      ..token = 'jwt'
      ..user = anna;
    api.meResult = ApiException("Can't reach the server.");
    await pumpApp(tester);

    expect(find.byType(DashboardScreen), findsOneWidget);
    await openSettings(tester);
    expect(find.text('User settings'), findsOneWidget);
  }, variant: android);

  testWidgets('Continue as guest opens the app; Settings offers signing in', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.text('Continue as guest'));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardScreen), findsOneWidget);
    expect(guests.guest, isTrue);

    await openSettings(tester);
    expect(find.textContaining('as a guest'), findsOneWidget);

    await tester.tap(find.text('Sign in or create an account'));
    await tester.pumpAndSettle();
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(guests.guest, isFalse);
  }, variant: android);

  testWidgets('a guest stays a guest after a restart', (tester) async {
    guests.guest = true;
    await pumpApp(tester);

    expect(find.byType(DashboardScreen), findsOneWidget);
  }, variant: android);

  testWidgets('Continue with Google signs in, sign out returns to login', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardScreen), findsOneWidget);

    await openSettings(tester);
    expect(find.text('User settings'), findsOneWidget);

    await signOut(tester);
    expect(find.text('Continue with Google'), findsOneWidget);
  }, variant: android);

  testWidgets('signing out keeps the food, for using the app as a guest', (
    tester,
  ) async {
    tokens.token = 'jwt';
    await pumpApp(tester);
    expect(find.text('Chicken breasts'), findsOneWidget);

    await openSettings(tester);
    await signOut(tester);
    expect(tokens.token, isNull);
    await tester.tap(find.text('Continue as guest'));
    await tester.pumpAndSettle();

    expect(find.text('Chicken breasts'), findsOneWidget);
  }, variant: android);

  testWidgets('the Add button opens Add food, from any tab', (tester) async {
    tokens.token = 'jwt';
    await pumpApp(tester);

    await openSettings(tester);
    await tester.tap(find.byTooltip('Add food'));
    await tester.pumpAndSettle();
    expect(find.byType(AddFoodScreen), findsOneWidget);
    expect(find.text('Add to fridge'), findsOneWidget);
  }, variant: android);

  testWidgets('messages float above the navigation bar', (tester) async {
    tokens.token = 'jwt';
    await pumpApp(tester);

    await tester.drag(find.text('Chicken breasts'), const Offset(-300, 0));
    await tester.pumpAndSettle();
    expect(find.text('Chicken breasts removed'), findsOneWidget);
    expect(
      // The card itself: the SnackBar widget spans its margins too.
      tester
          .getRect(
            find
                .descendant(
                  of: find.byType(SnackBar),
                  matching: find.byType(Material),
                )
                .first,
          )
          .bottom,
      lessThanOrEqualTo(tester.getRect(find.byTooltip('Add food')).top),
    );
  }, variant: android);

  testWidgets('the navigation bar keeps clear of Android\'s buttons', (
    tester,
  ) async {
    // Android's three-button bar: 48 logical pixels at the bottom.
    const inset = FakeViewPadding(bottom: 48 * 3);
    tester.view
      ..devicePixelRatio = 3
      ..padding = inset
      ..viewPadding = inset;
    addTearDown(tester.view.reset);
    tokens.token = 'jwt';
    await pumpApp(tester);

    final screenBottom = tester.view.physicalSize.height / 3;
    expect(
      tester.getRect(find.byTooltip('Add food')).bottom,
      screenBottom - 48 - 12,
    );
  }, variant: android);

  /// A guest adds food, then signs in with Google, and is asked about it.
  Future<void> addAsGuestThenSignIn(WidgetTester tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Continue as guest'));
    await tester.pumpAndSettle();
    ProviderScope.containerOf(tester.element(find.byType(FridgeFriendApp)))
        .read(foodItemsProvider.notifier)
        .add(food('a', name: 'Oat milk'));
    await tester.pumpAndSettle();
    expect(find.text('Oat milk'), findsOneWidget);

    await openSettings(tester);
    await tester.tap(find.text('Sign in or create an account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();
    expect(find.text('Add food to your account?'), findsOneWidget);
  }

  testWidgets("signing in asks to add a guest's food, and adds it", (
    tester,
  ) async {
    await addAsGuestThenSignIn(tester);

    await tester.tap(find.text('Add to account'));
    await tester.pumpAndSettle();

    expect(find.text('Add food to your account?'), findsNothing);
    expect(find.text('Oat milk'), findsOneWidget);
  }, variant: android);

  testWidgets("signing in asks to add a guest's food, and can keep it", (
    tester,
  ) async {
    await addAsGuestThenSignIn(tester);

    await tester.tap(find.text('Keep on this phone'));
    await tester.pumpAndSettle();

    expect(find.text('Oat milk'), findsNothing);
  }, variant: android);

  testWidgets('a backend error is shown on the login screen', (tester) async {
    api.signInError = ApiException(
      'Invalid email or password.',
      statusCode: 401,
    );
    await pumpApp(tester);
    await tester.tap(find.text('Continue with email'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'anna@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'wrong-password');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid email or password.'), findsOneWidget);
  }, variant: android);

  testWidgets('iOS offers Apple next to Google', (tester) async {
    await pumpApp(tester);

    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Apple'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
