import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_text.dart';

bool _isDark(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark;

/// The two fridges, with the black one made visible on the dark canvas.
class LogoMark extends StatelessWidget {
  const LogoMark({super.key, required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/images/logo_mark.svg',
    width: width,
    height: height,
    colorMapper: _isDark(context) ? const _DarkLogo() : null,
  );
}

class _DarkLogo extends ColorMapper {
  const _DarkLogo();

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) => id == 'Fridge L' && attributeName == 'fill'
      ? AppColors.darkLogoFridge
      : color;
}

/// "FridgeFriend" in the logo's two colours, readable on either theme.
TextSpan brandWordmark(BuildContext context, {double size = 18.333}) {
  final dark = _isDark(context);
  return TextSpan(
    children: [
      TextSpan(
        text: 'Fridge',
        style: AppText.brand(
          dark ? AppColors.darkTextPrimary : Colors.black,
          size: size,
        ),
      ),
      TextSpan(
        text: 'Friend',
        style: AppText.brand(
          dark ? AppColors.darkBrandPrimary : AppColors.brandPrimary,
          size: size,
        ),
      ),
    ],
  );
}
