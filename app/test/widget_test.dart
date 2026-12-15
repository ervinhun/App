import 'package:app/core/api/api_client.dart';
import 'package:app/core/device/phone_model.dart';
import 'package:app/core/auth/token_storage.dart';
import 'package:app/core/storage/hint_storage.dart';
import 'package:app/features/auth/data/google_auth.dart';
import 'package:app/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'package:app/features/notifications/data/background_refresh.dart';
import 'package:app/features/notifications/data/notification_api.dart';
import 'package:app/features/notifications/data/notification_service.dart';
import 'package:app/features/notifications/data/reminders_storage.dart';

import 'core/storage/fake_hint_storage.dart';
import 'features/notifications/fakes.dart';
import 'features/auth/fakes.dart';

void main() {
  late FakeTokenStorage tokens;
  late FakeAuthClient api;

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tokenStorageProvider.overrideWithValue(tokens),
          authClientProvider.overrideWithValue(api),
          signInClientProvider.overrideWithValue(api),
          phoneModelProvider.overrideWith((_) async => 'Pixel 8'),
          googleAuthProvider.overrideWithValue(FakeGoogleAuth()),
          hintStorageProvider.overrideWithValue(FakeHintStorage()),
          notificationServiceProvider.overrideWithValue(
            FakeNotificationService(),
          ),
          backgroundRefreshProvider.overrideWithValue(FakeBackgroundRefresh()),
          remindersStorageProvider.overrideWithValue(FakeRemindersStorage()),
          notificationApiProvider.overrideWithValue(
            FakeNotificationApi(fails: true),
          ),
        ],
        child: const FridgeFriendApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    tokens = FakeTokenStorage();
    api = FakeAuthClient();
  });

  // The variant sets and resets debugDefaultTargetPlatformOverride; resetting it in
  // tearDown is too late, the binding checks it is unset before tearDown runs.
  final android = TargetPlatformVariant.only(TargetPlatform.android);

  testWidgets('signed out: shows the login screen', (tester) async {
    await pumpApp(tester);

    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
  }, variant: android);

  testWidgets('stored token: goes straight to the home screen', (tester) async {
    tokens.token = 'jwt';
    await pumpApp(tester);

    expect(find.text('First dibs'), findsOneWidget);
    expect(find.textContaining('HELLO, ANNA!'), findsOneWidget);
  }, variant: android);

  testWidgets('Continue with Google signs in, sign out returns to login', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();
    expect(find.text('First dibs'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('User settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out').last);
    await tester.pumpAndSettle();
    expect(find.text('Continue with Google'), findsOneWidget);
  }, variant: android);

  testWidgets('a backend error is shown on the login screen', (tester) async {
    api.signInError = ApiException(
      'Invalid email or password.',
      statusCode: 401,
    );
    await pumpApp(tester);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'anna@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'wrong-password');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid email or password.'), findsOneWidget);
  }, variant: android);
}
