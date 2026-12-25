import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/core/theme/app_dimens.dart';
import 'package:app/features/fridges/data/fridge_spaces_controller.dart';
import 'package:app/features/fridges/presentation/fridge_page.dart';
import 'package:app/features/fridges/presentation/fridge_space_sheets.dart';
import 'package:app/features/settings/presentation/widgets/settings_widgets.dart';
import 'package:app/l10n/l10n.dart';

/// Opens [FridgesPage] the way Settings opens: a native sheet on iPhone whose
/// pages slide inside it, a page on Android.
void showFridgeManagement(BuildContext context) {
  if (Theme.of(context).platform == TargetPlatform.iOS) {
    showCupertinoSheet<void>(
      context: context,
      useNestedNavigation: true,
      topGap: AppDimens.sheetTopGap,
      scrollableBuilder: (_, controller) =>
          FridgesPage(scrollController: controller),
    );
  } else {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const FridgesPage()));
  }
}

/// Every fridge space the user is in, to open one, and ways to add another.
class FridgesPage extends ConsumerWidget {
  const FridgesPage({super.key, this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final spaces = ref.watch(fridgeSpacesProvider);
    return SettingsScaffold(
      title: l10n.fridgesManage,
      scrollController: scrollController,
      children: [
        if (spaces.hasValue)
          SettingsSection(
            children: [
              for (final space in spaces.requireValue.all)
                SettingsTile(
                  icon: LucideIcons.refrigerator,
                  title: space.name,
                  subtitle: space.isOwner
                      ? l10n.fridgeSpaceOwner
                      : l10n.fridgeSpaceMember,
                  showChevron: true,
                  onTap: () =>
                      pushSettingsPage(context, FridgePage(fridgeId: space.id)),
                ),
              if (spaces.requireValue.all.isEmpty)
                SettingsTile(title: l10n.fridgeSpaceNoneTitle),
            ],
          )
        else if (spaces.hasError)
          SettingsTile(
            title: ApiException.messageFor(spaces.error, l10n),
            subtitle: l10n.commonTryAgain,
            onTap: () => ref.invalidate(fridgeSpacesProvider),
          )
        else
          const Center(child: CircularProgressIndicator()),
        if (spaces.hasValue)
          SettingsSection(
            children: [
              SettingsTile(
                icon: LucideIcons.plus,
                title: l10n.fridgeSpaceCreate,
                onTap: () => showCreateFridgeSpace(context),
              ),
              SettingsTile(
                icon: LucideIcons.keyRound,
                title: l10n.fridgeSpaceJoinWithCode,
                onTap: () => showJoinFridgeSpace(context),
              ),
            ],
          ),
      ],
    );
  }
}
