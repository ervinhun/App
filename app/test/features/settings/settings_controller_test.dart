import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'package:app/features/settings/data/settings_controller.dart';

void main() {
  // On Android the language lives in the system settings; iOS keeps its own.
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  test(
    'theme and language are remembered, and null follows the device',
    () async {
      var container = ProviderContainer();
      addTearDown(container.dispose);
      expect(
        (await container.read(settingsControllerProvider.future)).locale,
        isNull,
      );

      final c = container.read(settingsControllerProvider.notifier);
      await c.setThemeMode(ThemeMode.dark);
      await c.setLocale(const Locale('hu'));

      container = ProviderContainer();
      final loaded = await container.read(settingsControllerProvider.future);
      expect(loaded.themeMode, ThemeMode.dark);
      expect(loaded.locale, const Locale('hu'));

      await container.read(settingsControllerProvider.notifier).setLocale(null);
      container = ProviderContainer();
      expect(
        (await container.read(settingsControllerProvider.future)).locale,
        isNull,
      );
    },
  );

  test(
    'Android 12 and older keep the language in shared preferences',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('fridgefriend/app_locale'),
            (call) async => call.method == 'isSupported' ? false : null,
          );
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(
              const MethodChannel('fridgefriend/app_locale'),
              null,
            ),
      );

      var container = ProviderContainer();
      addTearDown(container.dispose);
      await container.read(settingsControllerProvider.future);
      await container
          .read(settingsControllerProvider.notifier)
          .setLocale(const Locale('da'));

      container = ProviderContainer();
      expect(
        (await container.read(settingsControllerProvider.future)).locale,
        const Locale('da'),
      );
    },
  );
}
