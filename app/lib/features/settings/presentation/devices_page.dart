import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/features/settings/data/account_api.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/generated/app_localizations.dart';

/// The devices signed in to this account, with a log out button for the others.
class DevicesPage extends ConsumerWidget {
  const DevicesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final sessions = ref.watch(sessionsProvider);

    Future<void> logOut(DeviceSession s, String name) async {
      if (!await confirmDialog(
        context,
        message: l10n.logOutDeviceConfirm(name),
        confirmLabel: l10n.logOutDevice,
      )) {
        return;
      }
      if (!context.mounted) return;
      if (await runAction(
        context,
        () => ref.read(accountApiProvider).logOutSession(s.id),
      )) {
        ref.invalidate(sessionsProvider);
      }
    }

    return SettingsScaffold(
      title: l10n.devices,
      children: [
        sessions.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => SettingsTile(
            title: ApiException.messageFor(e, l10n),
            subtitle: l10n.retry,
            onTap: () => ref.invalidate(sessionsProvider),
          ),
          data: (list) => list.isEmpty
              ? SettingsTile(title: l10n.noDevices)
              : SettingsSection(
                  children: [
                    for (final s in list)
                      _tile(context, l10n, s, () => logOut(s, _name(s))),
                  ],
                ),
        ),
      ],
    );
  }

  static String _name(DeviceSession s) =>
      (s.deviceName?.isNotEmpty ?? false) ? s.deviceName! : s.platform;

  Widget _tile(
    BuildContext context,
    AppLocalizations l10n,
    DeviceSession s,
    VoidCallback onLogOut,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final last = s.lastUsedAt;
    return SettingsTile(
      icon: s.platform.toLowerCase() == 'ios'
          ? LucideIcons.smartphone
          : LucideIcons.tablet,
      title: _name(s),
      subtitle: s.isCurrent
          ? l10n.thisDevice
          : last == null
          ? null
          : l10n.lastActive(
              DateFormat.yMMMd(l10n.localeName).add_Hm().format(last.toLocal()),
            ),
      // This device signs out from "User settings".
      trailing: s.isCurrent
          ? null
          : IconButton(
              tooltip: l10n.logOutDevice,
              icon: Icon(LucideIcons.logOut, color: scheme.error),
              onPressed: onLogOut,
            ),
    );
  }
}
