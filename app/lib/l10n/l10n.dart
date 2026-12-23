import 'package:flutter/widgets.dart';

import 'package:app/l10n/generated/app_localizations.dart';

export 'package:app/l10n/generated/app_localizations.dart';

/// UI strings are generated from `app_en.arb` (and any other `app_<code>.arb`
/// next to it) by `flutter gen-l10n`; see `l10n.yaml`. Read them with
/// `context.l10n.someKey`.
extension AppLocalizationsContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
