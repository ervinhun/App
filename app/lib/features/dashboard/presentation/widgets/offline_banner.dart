import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/sync/connectivity.dart';
import 'package:app/core/sync/sync_controller.dart';
import 'package:app/core/theme/app_palette.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/l10n/l10n.dart';

/// Says when the app is offline, and that changes still count.
class OfflineBanner extends ConsumerWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sync = ref.watch(syncControllerProvider);
    final network = ref.watch(networkAvailableProvider).value ?? true;
    if (network && sync.reachable) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: context.palette.surfaceBlue,
          border: Border.all(color: context.palette.textSecondary),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          spacing: 8,
          children: [
            Icon(
              LucideIcons.cloudOff,
              size: 18,
              color: context.palette.brandAccent,
            ),
            Expanded(
              child: Text(
                [
                  context.l10n.offlineBanner,
                  if (sync.pending > 0)
                    context.l10n.offlineChangesWaiting(sync.pending),
                ].join(' '),
                style: AppText.nunito(
                  12,
                  FontWeight.w600,
                  context.palette.brandPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
