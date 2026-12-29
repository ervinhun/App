import 'package:material_ui/material_ui.dart';

/// The user's theme and language choice. A null [locale] follows the device.
class AppSettings {
  const AppSettings({this.themeMode = ThemeMode.system, this.locale});

  final ThemeMode themeMode;
  final Locale? locale;

  /// Languages the app is translated into: see `lib/l10n`. Names are in their
  /// own language on purpose, so a user can find theirs.
  static final languages = {
    Locale('en'): 'English',
    Locale('hu'): 'Magyar',
    Locale('da'): 'Dansk',
    Locale('pl'): 'Polski',
    Locale('sk'): 'Slovenčina',
  };
}
