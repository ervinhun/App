import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:app/core/api/api_config.dart';
import 'package:app/core/featureflags/feature_flags.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/sync/sync_controller.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/features/settings/data/settings_controller.dart';
import 'package:app/features/food/data/food_items_controller.dart';
import 'package:app/features/food/data/product_catalog_api.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/l10n/product_names.dart';

Future<void> main() async {
  ApiConfig.validate();
  WidgetsFlutterBinding.ensureInitialized();
  const app = ProviderScope(child: FridgeFriendApp());
  // Without a DSN Sentry does nothing, so local builds report no errors.
  if (ApiConfig.sentryDsn.isEmpty) return runApp(app);
  await SentryFlutter.init((options) {
    options.dsn = ApiConfig.sentryDsn;
    options.beforeSend = withoutSqlValues;
  }, appRunner: () => runApp(SentryWidget(child: app)));
}

/// A database error's text ends with the SQL statement and its values, which
/// are the user's food and id. Only what comes before is sent.
@visibleForTesting
SentryEvent? withoutSqlValues(SentryEvent event, Hint hint) {
  const marker = 'Causing statement';
  for (final e in event.exceptions ?? const <SentryException>[]) {
    final text = e.value;
    if (text != null && text.contains(marker)) {
      e.value = text.split(marker).first.trimRight();
    }
  }
  return event;
}

class FridgeFriendApp extends ConsumerWidget {
  const FridgeFriendApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Refreshes the product types on every launch, so the latest are saved on
    // the device before the type picker needs them offline.
    ref.listen(productTypesProvider, (_, _) {});
    // Reads the food on the phone during the startup check, so My food
    // rarely has to show the loading screen again.
    ref.listen(foodItemsProvider, (_, _) {});
    // Sends changes when the connection comes back, whichever tab is open.
    ref.listen(syncControllerProvider, (_, _) {});
    ref.watch(syncRefreshProvider);
    ref.watch(featureFlagRefreshProvider);
    final settings = ref.watch(settingsControllerProvider).value;
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: settings?.themeMode ?? ThemeMode.system,
      locale: settings?.locale,
      // Not AppLocalizations.localizationsDelegates: it lists Flutter's own
      // Material and Cupertino delegates, but material_ui and cupertino_ui
      // look for their own, and fail with "No MaterialLocalizations found".
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ProductNames.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      // The first device language we have, else English. Flutter's own
      // fallback would be the first supported locale, which is Danish.
      localeListResolutionCallback: (locales, supported) {
        for (final l in locales ?? const <Locale>[]) {
          for (final s in supported) {
            if (s.languageCode == l.languageCode) return s;
          }
        }
        return const Locale('en');
      },
      routerConfig: ref.watch(routerProvider),
    );
  }
}
