import 'package:material_ui/material_ui.dart';

import 'package:app/core/theme/app_palette.dart';
import 'package:app/core/theme/app_text.dart';

/// Space either side of a sheet's content.
const sheetPadding = 22.0;

/// Shows a sheet that slides up over the whole app, navigation bar
/// included, and is swiped down to close. Every sheet goes through here so
/// they look alike; the colour, corners and drag handle are in AppTheme's
/// bottomSheetTheme.
///
/// [heightFactor] gives it a fixed share of the screen, for content that
/// scrolls; otherwise it is as tall as its content.
Future<T?> showAppSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  double? heightFactor,
}) => showModalBottomSheet<T>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  builder: heightFactor == null
      ? builder
      : (context) => FractionallySizedBox(
          heightFactor: heightFactor,
          child: builder(context),
        ),
);

/// A sheet's title, with an optional line under it and an action on the
/// right, e.g. Reset.
class SheetHeader extends StatelessWidget {
  const SheetHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
  });

  final String title;
  final String? subtitle;

  /// Before the title, e.g. a back arrow.
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      ?leading,
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2,
          children: [
            Text(
              title,
              style: AppText.nunito(
                20,
                FontWeight.w800,
                context.palette.textPrimary,
              ),
            ),
            if (subtitle case final subtitle?)
              Text(
                subtitle,
                style: AppText.nunito(
                  12,
                  FontWeight.w500,
                  context.palette.textSecondary,
                ),
              ),
          ],
        ),
      ),
      ?trailing,
    ],
  );
}
