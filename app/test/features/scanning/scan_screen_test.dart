import 'package:app/core/storage/hint_storage.dart';
import 'package:app/features/scanning/presentation/scan_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app/l10n/generated/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../core/storage/fake_hint_storage.dart';

void main() {
  testWidgets('declining the Open Food Facts notice leaves the scan page', (
    tester,
  ) async {
    final hints = FakeHintStorage();
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Builder(
            builder: (context) => TextButton(
              onPressed: () => context.push('/scan'),
              child: const Text('Open scan'),
            ),
          ),
        ),
        GoRoute(path: '/scan', builder: (_, _) => const ScanScreen()),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [hintStorageProvider.overrideWithValue(hints)],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );

    await tester.tap(find.text('Open scan'));
    await tester.pumpAndSettle();
    expect(find.text('Product data from Open Food Facts'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Open scan'), findsOneWidget);
    expect(hints.scanConsent, isFalse);
  });

  testWidgets('a denied camera offers the phone settings', (tester) async {
    var settings = 0, retry = 0;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CameraErrorView(
          denied: true,
          onRetry: () => retry++,
          onOpenSettings: () => settings++,
        ),
      ),
    );
    await tester.tap(find.text('Open settings'));
    await tester.tap(find.text('Try again'));
    expect((settings, retry), (1, 1));
  });

  testWidgets('another camera error only offers a retry', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CameraErrorView(denied: false, onRetry: () {}),
      ),
    );
    expect(find.text('Open settings'), findsNothing);
    expect(find.text('Try again'), findsOneWidget);
  });
}
