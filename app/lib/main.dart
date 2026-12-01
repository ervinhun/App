import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/core/api/api_config.dart';
import 'package:app/core/featureflags/feature_flags.dart';
import 'package:app/core/router/app_router.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/features/settings/data/settings_controller.dart';
import 'package:app/l10n/generated/app_localizations.dart';

void main() {
  ApiConfig.validate();
  runApp(const ProviderScope(child: FridgeFriendApp()));
}

class FridgeFriendApp extends ConsumerWidget {
  const FridgeFriendApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(featureFlagRefreshProvider);
    final settings = ref.watch(settingsControllerProvider).value;
    return MaterialApp.router(
      title: 'FridgeFriend',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: settings?.themeMode ?? ThemeMode.system,
      locale: settings?.locale,
      // Not AppLocalizations.localizationsDelegates: it lists Flutter's own
      // Material and Cupertino delegates, but material_ui and cupertino_ui
      // look for their own, and fail with "No MaterialLocalizations found".
      localizationsDelegates: const [
        AppLocalizations.delegate,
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
