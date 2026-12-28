import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/storage/hint_storage.dart';
import 'package:app/core/theme/app_palette.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/l10n/l10n.dart';

/// Whether to teach the swipe gestures: true until the user first swipes a
/// card or closes the tip.
class SwipeHintController extends AsyncNotifier<bool> {
  @override
  Future<bool> build() async =>
      !await ref.read(hintStorageProvider).swipeHintDone();

  Future<void> done() async {
    if (state.value == false) return;
    state = const AsyncData(false);
    await ref.read(hintStorageProvider).markSwipeHintDone();
  }
}

final swipeHintProvider = AsyncNotifierProvider<SwipeHintController, bool>(
  SwipeHintController.new,
);

/// "Tip: swipe a card → to mark it opened, or ← to remove it."
class SwipeHintBanner extends StatelessWidget {
  const SwipeHintBanner({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
    decoration: BoxDecoration(
      color: context.palette.surfaceBlue,
      border: Border.all(color: context.palette.textSecondary),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Row(
      children: [
        Icon(LucideIcons.hand, size: 18, color: context.palette.brandAccent),
        const SizedBox(width: 8),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${context.l10n.dashboardSwipeHintTitle} ',
                  style: AppText.nunito(
                    12,
                    FontWeight.w800,
                    context.palette.textPrimary,
                  ),
                ),
                TextSpan(text: context.l10n.dashboardSwipeHintBody),
              ],
            ),
            style: AppText.nunito(
              12,
              FontWeight.w600,
              context.palette.brandPrimary,
            ),
          ),
        ),
        IconButton(
          tooltip: context.l10n.dashboardSwipeHintClose,
          onPressed: onClose,
          visualDensity: VisualDensity.compact,
          icon: Icon(
            LucideIcons.x,
            size: 18,
            color: context.palette.textSecondary,
          ),
        ),
      ],
    ),
  );
}
