import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/core/theme/app_palette.dart';

/// The logo, fridge switcher and notifications.
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.fridgeName,
    required this.hasUnread,
    required this.onSwitchFridge,
    required this.onNotifications,
  });

  final String fridgeName;
  final bool hasUnread;
  final VoidCallback onSwitchFridge;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      // Shrinks rather than overflows on narrow screens or large text.
      const Expanded(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: _Brand(),
        ),
      ),
      const SizedBox(width: 8),
      _FridgeSwitcher(name: fridgeName, onTap: onSwitchFridge),
      const SizedBox(width: 8),
      _NotificationsButton(hasUnread: hasUnread, onTap: onNotifications),
    ],
  );
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox.square(
        dimension: 34,
        child: Padding(
          padding: const EdgeInsets.only(left: 3.67, top: 3.67),
          child: Align(
            alignment: Alignment.topLeft,
            child: SvgPicture.asset(
              'assets/images/logo_mark.svg',
              width: 26.66,
              height: 27.12,
            ),
          ),
        ),
      ),
      const SizedBox(width: 7),
      Text.rich(
        TextSpan(
          children: [
            TextSpan(text: 'Fridge', style: AppText.brand(Colors.black)),
            TextSpan(
              text: 'Friend',
              style: AppText.brand(AppColors.brandPrimary),
            ),
          ],
        ),
      ),
    ],
  );
}

class _FridgeSwitcher extends StatelessWidget {
  const _FridgeSwitcher({required this.name, required this.onTap});

  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => _OutlinedPill(
    onTap: onTap,
    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          style: AppText.nunito(
            12,
            FontWeight.w700,
            context.palette.brandAccent,
          ),
        ),
        const SizedBox(width: 5),
        Icon(
          LucideIcons.chevronDown,
          size: 11,
          color: context.palette.brandAccent,
        ),
      ],
    ),
  );
}

class _NotificationsButton extends StatelessWidget {
  const _NotificationsButton({required this.hasUnread, required this.onTap});

  final bool hasUnread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: hasUnread
        ? context.l10n.dashboardNotificationsUnread
        : context.l10n.dashboardFeatureNotifications,
    child: _OutlinedPill(
      onTap: onTap,
      child: SizedBox.square(
        dimension: 38,
        child: Stack(
          children: [
            Center(
              child: Icon(
                LucideIcons.bell,
                size: 18,
                color: context.palette.brandAccent,
              ),
            ),
            if (hasUnread)
              Positioned(
                left: 24,
                top: 7,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: AppColors.statusSoon,
                    border: Border.all(color: context.palette.surface),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

/// The light blue, outlined pill shape used by the header buttons.
class _OutlinedPill extends StatelessWidget {
  const _OutlinedPill({
    required this.onTap,
    required this.child,
    this.padding = EdgeInsets.zero,
  });

  final VoidCallback onTap;
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Material(
    color: context.palette.surfaceBlue,
    shape: StadiumBorder(
      side: BorderSide(color: context.palette.textSecondary),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(padding: padding, child: child),
    ),
  );
}
