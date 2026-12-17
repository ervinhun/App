import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/features/settings/data/settings_controller.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/generated/app_localizations.dart';

/// A page of options where one is ticked, for language and theme.
class ChoicePage<T> extends ConsumerWidget {
  const ChoicePage({
    super.key,
    required this.title,
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  /// Resolved on every build, so they follow a language change.
  final String Function(AppLocalizations) title;
  final List<(T, String)> Function(AppLocalizations) options;

  /// Read on every build, so the tick follows the stored setting.
  final T Function() selected;
  final Future<void> Function(T) onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(settingsControllerProvider);
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return SettingsScaffold(
      title: title(l10n),
      children: [
        SettingsSection(
          children: [
            for (final (value, label) in options(l10n))
              SettingsTile(
                title: label,
                onTap: () => onSelect(value),
                trailing: value == selected()
                    ? Icon(Icons.check, color: scheme.primary)
                    : null,
              ),
          ],
        ),
      ],
    );
  }
}
