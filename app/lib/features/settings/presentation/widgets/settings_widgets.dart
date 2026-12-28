import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/core/theme/app_dimens.dart';
import 'package:app/core/theme/app_text.dart';
import 'package:app/l10n/generated/app_localizations.dart';

/// A settings page: the title in the app bar and a scrolling list below.
/// On the first page of the iOS sheet it shows "Close" instead of a back arrow.
class SettingsScaffold extends StatelessWidget {
  const SettingsScaffold({
    super.key,
    required this.title,
    required this.children,
    this.actions,
    this.scrollController,
    this.isTab = false,
  });

  final String title;
  final List<Widget> children;
  final List<Widget>? actions;

  /// The iOS sheet's controller: with it, pulling the list down while it is at
  /// the top drags the sheet down.
  final ScrollController? scrollController;

  /// The Settings tab: not a sheet, so no "Close", and the list ends above the
  /// floating navigation bar.
  final bool isTab;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isSheetRoot = !isTab && !Navigator.of(context).canPop();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Text(title, style: AppText.title(scheme.onSurface)),
        leadingWidth: isSheetRoot ? AppDimens.closeButtonWidth : null,
        leading: isSheetRoot
            ? TextButton(
                onPressed: () =>
                    Navigator.of(context, rootNavigator: true).pop(),
                child: Text(AppLocalizations.of(context).close),
              )
            : null,
        actions: actions,
      ),
      body: ListView(
        controller: scrollController,
        // Scrollable even when short, so a pull-down always reaches the sheet.
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppDimens.pagePadding).copyWith(
          bottom:
              AppDimens.pagePadding +
              (isTab ? MediaQuery.paddingOf(context).bottom : 0),
        ),
        children: children,
      ),
    );
  }
}

/// A labelled group of rows.
class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key, this.label, required this.children});

  final String? label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppDimens.spaceS),
              child: Text(
                label!.toUpperCase(),
                style: AppText.sectionLabel(scheme.onSurfaceVariant),
              ),
            ),
          for (final c in children)
            Padding(
              padding: const EdgeInsets.only(bottom: AppDimens.spaceS),
              child: c,
            ),
        ],
      ),
    );
  }
}

/// One tappable row. Without [onTap] and [trailing] it is a plain label.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.title,
    this.icon,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.showChevron = false,
    this.destructive = false,
  });

  final String title;
  final IconData? icon;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showChevron;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = destructive ? scheme.error : scheme.onSurface;
    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.radiusTile),
        side: BorderSide(
          color: scheme.outlineVariant,
          width: AppDimens.borderWidth,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppDimens.tileMinHeight),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimens.spaceL,
              vertical: AppDimens.spaceM,
            ),
            child: Row(
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: AppDimens.tileIconSize,
                    color: destructive ? scheme.error : scheme.primary,
                  ),
                  const SizedBox(width: AppDimens.spaceM),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppText.body(color)),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: AppText.caption(scheme.onSurfaceVariant),
                        ),
                    ],
                  ),
                ),
                ?trailing,
                if (showChevron)
                  Icon(
                    Icons.chevron_right,
                    size: AppDimens.chevronSize,
                    color: scheme.primary,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Opens a settings sub page. In the iOS sheet it slides in at the sheet's
/// size and swipes back from the left edge.
Future<T?> pushSettingsPage<T>(BuildContext context, Widget page) =>
    Navigator.of(context).push<T>(MaterialPageRoute(builder: (_) => page));

/// Asks yes/no. Returns whether the user confirmed.
Future<bool> confirmDialog(
  BuildContext context, {
  required String message,
  required String confirmLabel,
}) async {
  final l10n = AppLocalizations.of(context);
  return await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(confirmLabel),
            ),
          ],
        ),
      ) ??
      false;
}

/// One input in [showFieldsDialog].
class DialogField {
  const DialogField(
    this.label, {
    this.initial = '',
    this.obscure = false,
    this.keyboard,
  });

  final String label;
  final String initial;
  final bool obscure;
  final TextInputType? keyboard;
}

/// A dialog with text fields. Returns their values, or null if cancelled.
/// Empty fields cannot be submitted.
Future<List<String>?> showFieldsDialog(
  BuildContext context, {
  required String title,
  required List<DialogField> fields,
  required String confirmLabel,
  String? message,
}) => showDialog<List<String>>(
  context: context,
  builder: (_) => _FieldsDialog(
    title: title,
    fields: fields,
    confirmLabel: confirmLabel,
    message: message,
  ),
);

class _FieldsDialog extends StatefulWidget {
  const _FieldsDialog({
    required this.title,
    required this.fields,
    required this.confirmLabel,
    this.message,
  });

  final String title;
  final List<DialogField> fields;
  final String confirmLabel;
  final String? message;

  @override
  State<_FieldsDialog> createState() => _FieldsDialogState();
}

class _FieldsDialogState extends State<_FieldsDialog> {
  late final _controllers = [
    for (final f in widget.fields) TextEditingController(text: f.initial),
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _valid => _controllers.every((c) => c.text.trim().isNotEmpty);

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.message != null) ...[
          Text(widget.message!),
          const SizedBox(height: 12),
        ],
        for (final (i, f) in widget.fields.indexed)
          TextField(
            controller: _controllers[i],
            obscureText: f.obscure,
            keyboardType: f.keyboard,
            autofocus: i == 0 && widget.message == null,
            decoration: InputDecoration(labelText: f.label),
            onChanged: (_) => setState(() {}),
          ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(AppLocalizations.of(context).cancel),
      ),
      TextButton(
        onPressed: _valid
            ? () => Navigator.pop(context, [
                for (final c in _controllers) c.text.trim(),
              ])
            : null,
        child: Text(widget.confirmLabel),
      ),
    ],
  );
}

void showSnack(BuildContext context, String message) =>
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));

/// Runs [action]; shows the error as a snack bar if it fails. Returns whether it worked.
Future<bool> runAction(
  BuildContext context,
  Future<void> Function() action,
) async {
  try {
    await action();
    return true;
  } catch (e) {
    if (context.mounted) {
      showSnack(
        context,
        ApiException.messageFor(e, AppLocalizations.of(context)),
      );
    }
    return false;
  }
}

Future<void> copyToClipboard(String text) =>
    Clipboard.setData(ClipboardData(text: text));
