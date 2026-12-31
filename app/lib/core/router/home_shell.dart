import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/router/add_food_requests.dart';
import 'package:app/core/router/native_tab_bar.dart';
import 'package:app/features/settings/presentation/settings_home.dart';
import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_palette.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/features/food/presentation/guest_food_prompt.dart';
import 'package:app/l10n/l10n.dart';

/// The signed-in app: one tab per branch of [shell], under a floating
/// navigation bar with an Add button beside it.
///
/// The bar looks the same everywhere. On iOS it is made of UIKit's own parts
/// (see [NativeTabBar]), Liquid Glass from iOS 26; elsewhere Flutter draws it
/// from the design. The tabs scroll on underneath it: the body gets the bar's
/// height as bottom padding.
class HomeShell extends ConsumerWidget {
  const HomeShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  // In branch order: see the StatefulShellRoute in app_router.dart.
  static List<NativeTab> destinations(AppLocalizations l10n) => [
    NativeTab(label: l10n.navMyFood, icon: LucideIcons.refrigerator),
    NativeTab(label: l10n.navSettings, icon: LucideIcons.settings),
  ];

  static NativeTab addAction(AppLocalizations l10n) =>
      NativeTab(label: l10n.navAddFood, icon: LucideIcons.plus);

  static const _settingsIndex = 1;

  void _select(BuildContext context, int index) {
    // On iPhone Settings is a sheet over the current tab, not a tab of its own.
    if (index == _settingsIndex &&
        Theme.of(context).platform == TargetPlatform.iOS) {
      showSettings(context);
      return;
    }
    // Tapping the current tab again goes back to its start.
    shell.goBranch(index, initialLocation: index == shell.currentIndex);
  }

  void _add(WidgetRef ref) {
    if (shell.currentIndex != 0) shell.goBranch(0);
    ref.read(addFoodRequestsProvider.notifier).request();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    backgroundColor: context.palette.canvas,
    extendBody: true,
    body: GuestFoodPrompt(child: shell),
    bottomNavigationBar: Theme.of(context).platform == TargetPlatform.iOS
        ? NativeTabBar(
            // UIKit gets the labels and colours once, when the view is made,
            // so a new language or theme makes a new view.
            key: ValueKey((
              Localizations.localeOf(context),
              Theme.of(context).brightness,
            )),
            tabs: destinations(context.l10n),
            selectedIndex: shell.currentIndex,
            action: addAction(context.l10n),
            onSelected: (i) => _select(context, i),
            onAction: () => _add(ref),
          )
        : _FloatingBar(
            selectedIndex: shell.currentIndex,
            onSelected: (i) => _select(context, i),
            onAdd: () => _add(ref),
          ),
  );
}

/// The design's floating bar: the tabs in a frosted pill, and a round Add
/// button beside it.
class _FloatingBar extends StatelessWidget {
  const _FloatingBar({
    required this.selectedIndex,
    required this.onSelected,
    required this.onAdd,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    // A gap on top of the system's own bar or gesture handle, not instead of
    // it, so the bar never touches Android's navigation buttons.
    child: Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 12),
      child: Row(
        spacing: 16,
        children: [
          Expanded(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(30)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowInk10,
                    offset: Offset(0, 4),
                    blurRadius: 16,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: Container(
                    height: 60,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: context.palette.surface.withValues(alpha: 0.7),
                      border: Border.all(color: context.palette.surface),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      spacing: 4,
                      children: [
                        for (final (i, tab) in HomeShell.destinations(
                          context.l10n,
                        ).indexed)
                          Expanded(
                            child: _Destination(
                              tab: tab,
                              active: i == selectedIndex,
                              onTap: () => onSelected(i),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Tooltip(
            message: context.l10n.navAddFood,
            child: Material(
              color: context.palette.brandPrimary,
              shape: const CircleBorder(),
              elevation: 4,
              shadowColor: AppColors.shadowInk25,
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onAdd,
                child: SizedBox.square(
                  dimension: 60,
                  child: Icon(
                    LucideIcons.plus,
                    size: 22,
                    color: context.palette.surface,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _Destination extends StatelessWidget {
  const _Destination({
    required this.tab,
    required this.active,
    required this.onTap,
  });

  final NativeTab tab;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: active,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(26),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 2,
        children: [
          Icon(tab.icon, size: 22, color: context.palette.brandPrimary),
          Text(
            tab.label,
            style: AppText.nunito(
              10,
              active ? FontWeight.w800 : FontWeight.w500,
              context.palette.brandPrimary,
            ),
          ),
        ],
      ),
    ),
  );
}
