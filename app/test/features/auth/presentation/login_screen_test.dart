import 'package:app/core/api/api_client.dart';
import 'package:app/core/device/phone_model.dart';
import 'package:app/core/auth/token_storage.dart';
import 'package:app/core/featureflags/feature_flags.dart';
import 'package:app/features/auth/data/google_auth.dart';
import 'package:app/features/dashboard/presentation/dashboard_screen.dart';
import 'package:app/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../core/db/test_database.dart';
import '../fakes.dart';

void main() {
  late FakeAuthClient api;
  late FakeGoogleAuth google;
  late bool emailLogin;

  setUp(() {
    api = FakeAuthClient();
    google = FakeGoogleAuth();
    emailLogin = true;
  });

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          inMemoryDatabase(),
          tokenStorageProvider.overrideWithValue(FakeTokenStorage()),
          authClientProvider.overrideWithValue(api),
          signInClientProvider.overrideWithValue(api),
          phoneModelProvider.overrideWith((_) async => 'Pixel 8'),
          googleAuthProvider.overrideWithValue(google),
          featureEnabledProvider.overrideWith(
            (ref, feature) => feature == 'emailLogin' && emailLogin,
          ),
        ],
        child: const FridgeFriendApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapGoogle(WidgetTester tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();
  }

  /// The text field under [label].
  Finder field(String label) => find.descendant(
    of: find
        .ancestor(of: find.text(label), matching: find.byType(Column))
        .first,
    matching: find.byType(TextFormField),
  );

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.ensureVisible(find.text(text));
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> register(
    WidgetTester tester, {
    required String password,
    required String confirmation,
  }) async {
    await pumpApp(tester);
    await tap(tester, 'Continue with email');
    await tap(tester, 'New here? Create an account');
    await tester.enterText(field('Name'), 'Anna');
    await tester.enterText(field('Email'), 'anna@example.com');
    await tester.enterText(field('Password'), password);
    await tester.enterText(field('Confirm password'), confirmation);
    await tap(tester, 'Create account');
  }

  testWidgets('on a wide screen the login form is centred', (tester) async {
    tester.view
      ..physicalSize = const Size(1000, 2000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpApp(tester);
    expect(
      tester.getCenter(find.text('Less waste. More ease.')).dx,
      closeTo(500, 1),
    );
  });

  testWidgets('emailLogin off: no way to continue with email', (tester) async {
    emailLogin = false;

    await pumpApp(tester);

    expect(find.text('Continue with email'), findsNothing);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue as guest'), findsOneWidget);
  });

  testWidgets('shows the message of a backend error', (tester) async {
    api.signInError = ApiException('Invalid sign-in token.', statusCode: 401);

    await tapGoogle(tester);

    expect(find.text('Invalid sign-in token.'), findsOneWidget);
  });

  group('registering', () {
    testWidgets('asks to confirm the password', (tester) async {
      await pumpApp(tester);
      await tap(tester, 'Continue with email');
      expect(find.text('Confirm password'), findsNothing);

      await tap(tester, 'New here? Create an account');

      expect(field('Confirm password'), findsOneWidget);
    });

    testWidgets('creates the account when both passwords match', (
      tester,
    ) async {
      await register(
        tester,
        password: 'correct-horse',
        confirmation: 'correct-horse',
      );

      expect(find.byType(DashboardScreen), findsOneWidget);
    });

    testWidgets('stops when the passwords differ', (tester) async {
      await register(
        tester,
        password: 'correct-horse',
        confirmation: 'correct-house',
      );

      expect(find.text("Passwords don't match"), findsOneWidget);
      expect(find.byType(DashboardScreen), findsNothing);
    });
  });

  testWidgets('Continue with email opens the form, and back closes it', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(find.text('Email'), findsNothing);

    await tap(tester, 'Continue with email');
    expect(field('Email'), findsOneWidget);
    expect(field('Password'), findsOneWidget);

    await tap(tester, 'Other ways to sign in');
    expect(find.text('Email'), findsNothing);
    expect(find.text('Continue with Google'), findsOneWidget);
  });

  testWidgets('hides the details of any other error', (tester) async {
    google.signInError = StateError('Google did not return an ID token.');

    await tapGoogle(tester);

    expect(find.textContaining('ID token'), findsNothing);
    expect(find.textContaining('Bad state'), findsNothing);
    expect(
      find.text('Something went wrong. Please try again.'),
      findsOneWidget,
    );
  });
}
