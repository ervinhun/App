import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/features/scanning/data/barcode_database_api.dart';
import 'package:app/features/scanning/data/barcode_database_store.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/generated/app_localizations.dart';

/// Download or delete the country product databases. Used from Settings and
/// the first time the scan page opens.
class BarcodeDatabasesPage extends ConsumerStatefulWidget {
  const BarcodeDatabasesPage({super.key});

  @override
  ConsumerState<BarcodeDatabasesPage> createState() =>
      _BarcodeDatabasesPageState();
}

class _BarcodeDatabasesPageState extends ConsumerState<BarcodeDatabasesPage> {
  /// Countries being downloaded, with their progress (null: unknown yet).
  final _downloading = <String, double?>{};
  final _cancel = CancelToken();

  @override
  void initState() {
    super.initState();
    // This page owns the downloads, and none runs yet.
    ref.read(barcodeDatabaseStoreProvider).clearPartialDownloads();
  }

  @override
  void dispose() {
    // Leaving the page stops the downloads, so none runs unseen or twice.
    _cancel.cancel();
    super.dispose();
  }

  Future<void> _download(BarcodeDatabaseInfo info) async {
    final code = info.code;
    setState(() => _downloading[code] = null);
    try {
      await ref
          .read(barcodeDatabaseApiProvider)
          .download(
            code,
            version: info.updatedAt,
            cancelToken: _cancel,
            onProgress: (p) {
              if (mounted) setState(() => _downloading[code] = p);
            },
          );
    } catch (e) {
      if (mounted) {
        showSnack(
          context,
          e is FormatException
              ? AppLocalizations.of(context).databaseInvalid
              : ApiException.messageFor(e, AppLocalizations.of(context)),
        );
      }
    }
    if (!mounted) return;
    setState(() => _downloading.remove(code));
    ref.invalidate(installedDatabasesProvider);
  }

  Future<void> _delete(BarcodeDatabaseInfo info) async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(
      context,
      message: l10n.databaseDeleteConfirm(info.name),
      confirmLabel: l10n.delete,
    );
    if (!ok) return;
    await ref.read(barcodeDatabaseStoreProvider).remove(info.code);
    ref.invalidate(installedDatabasesProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final available = ref.watch(availableDatabasesProvider);
    final installed = ref.watch(installedDatabasesProvider).value ?? {};
    final outdated = ref.watch(outdatedDatabasesProvider).value ?? {};
    // A downloaded country the backend no longer lists can still be deleted.
    final byCode = {
      for (final c in available.value ?? <BarcodeDatabaseInfo>[]) c.code: c,
      for (final c in installed)
        c: (available.value ?? []).firstWhere(
          (i) => i.code == c,
          orElse: () => BarcodeDatabaseInfo(code: c, name: c),
        ),
    };

    return SettingsScaffold(
      title: l10n.barcodeDatabases,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Text(l10n.databasesIntro),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Text(
            l10n.scanAttribution,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        if (available.hasError)
          SettingsTile(
            icon: LucideIcons.refreshCw,
            title: ApiException.messageFor(available.error, l10n),
            subtitle: l10n.tapToRetry,
            onTap: () => ref.invalidate(availableDatabasesProvider),
          )
        else if (available.isLoading && byCode.isEmpty)
          const Center(child: CircularProgressIndicator()),
        SettingsSection(
          children: [
            for (final info in byCode.values)
              SettingsTile(
                title: info.name,
                subtitle: [
                  if (outdated.contains(info.code))
                    l10n.databaseUpdateAvailable
                  else if (installed.contains(info.code))
                    l10n.databaseDownloaded,
                  if (info.productCount != null)
                    l10n.databaseProducts(info.productCount!),
                  if (info.sizeBytes != null)
                    '${(info.sizeBytes! / 1e6).toStringAsFixed(1)} MB',
                  if (info.updatedAt != null)
                    l10n.databaseUpdated(
                      DateFormat.yMMMd(
                        Localizations.localeOf(context).toString(),
                      ).format(info.updatedAt!.toLocal()),
                    ),
                ].join(' · '),
                trailing: _downloading.containsKey(info.code)
                    ? SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(
                          value: _downloading[info.code],
                          strokeWidth: 3,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (outdated.contains(info.code))
                            IconButton(
                              tooltip: l10n.databaseUpdate,
                              icon: const Icon(LucideIcons.refreshCw),
                              onPressed: () => _download(info),
                            ),
                          IconButton(
                            tooltip: installed.contains(info.code)
                                ? l10n.delete
                                : l10n.databaseDownload,
                            icon: Icon(
                              installed.contains(info.code)
                                  ? LucideIcons.trash2
                                  : LucideIcons.download,
                            ),
                            onPressed: () => installed.contains(info.code)
                                ? _delete(info)
                                : _download(info),
                          ),
                        ],
                      ),
              ),
          ],
        ),
      ],
    );
  }
}
