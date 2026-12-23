import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:app/features/settings/domain/app_settings.dart';

/// Theme and language, kept in shared preferences.
class SettingsController extends AsyncNotifier<AppSettings> {
  static const _themeKey = 'theme_mode';
  static const _localeKey = 'locale';

  /// Android 13+ has a per-app language in the system settings. It is the
  /// source of truth there, so the two never disagree. iOS and Android 12 and
  /// older have no way to set it from the app, so the app keeps its own
  /// choice; with none ("System default") it follows the device language.
  static const _systemLocale = MethodChannel('fridgefriend/app_locale');
  bool _usesSystemLocale = false;

  Future<bool> _checkSystemLocale() async {
    if (defaultTargetPlatform != TargetPlatform.android) return false;
    try {
      return await _systemLocale.invokeMethod<bool>('isSupported') ?? false;
    } on MissingPluginException {
      // No native side (tests): treat it as supported, as before.
      return true;
    }
  }

  final _prefs = SharedPreferencesAsync();

  Future<String?> _readLocale() async {
    if (!_usesSystemLocale) return _prefs.getString(_localeKey);
    try {
      return await _systemLocale.invokeMethod<String>('get');
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Future<AppSettings> build() async {
    // The language can also change in the system settings while we run.
    final observer = _LocaleObserver(() async {
      final locale = await _readLocale();
      state = AsyncData(
        AppSettings(
          themeMode: _current.themeMode,
          locale: locale == null ? null : Locale(locale),
        ),
      );
    });
    WidgetsBinding.instance.addObserver(observer);
    ref.onDispose(() => WidgetsBinding.instance.removeObserver(observer));

    _usesSystemLocale = await _checkSystemLocale();
    final theme = await _prefs.getString(_themeKey);
    final locale = await _readLocale();
    return AppSettings(
      themeMode: ThemeMode.values.asNameMap()[theme] ?? ThemeMode.system,
      locale: locale == null ? null : Locale(locale),
    );
  }

  AppSettings get _current => state.value ?? const AppSettings();

  Future<void> setThemeMode(ThemeMode mode) async {
    state = AsyncData(AppSettings(themeMode: mode, locale: _current.locale));
    await _prefs.setString(_themeKey, mode.name);
  }

  /// Null follows the device language.
  Future<void> setLocale(Locale? locale) async {
    state = AsyncData(
      AppSettings(themeMode: _current.themeMode, locale: locale),
    );
    if (_usesSystemLocale) {
      try {
        await _systemLocale.invokeMethod<void>('set', locale?.languageCode);
      } on MissingPluginException {
        // No native side (tests): nothing to sync.
      }
    } else if (locale == null) {
      await _prefs.remove(_localeKey);
    } else {
      await _prefs.setString(_localeKey, locale.languageCode);
    }
  }
}

class _LocaleObserver with WidgetsBindingObserver {
  _LocaleObserver(this._onChange);

  final void Function() _onChange;

  @override
  void didChangeLocales(List<Locale>? locales) => _onChange();
}

final settingsControllerProvider =
    AsyncNotifierProvider<SettingsController, AppSettings>(
      SettingsController.new,
    );
