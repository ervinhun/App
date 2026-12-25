import 'package:app/core/theme/app_colors.dart';
import 'package:app/core/theme/app_theme.dart';
import 'package:app/core/widgets/logo_mark.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  /// The colours of "Fridge" and "Friend" under [theme].
  Future<List<Color?>> wordmarkColors(
    WidgetTester tester,
    ThemeData theme,
  ) async {
    late TextSpan span;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Builder(
          builder: (context) {
            span = brandWordmark(context);
            return const LogoMark(width: 20, height: 20);
          },
        ),
      ),
    );
    return [for (final c in span.children!) c.style!.color];
  }

  testWidgets('the wordmark is readable on the light theme', (tester) async {
    expect(await wordmarkColors(tester, AppTheme.light), [
      Colors.black,
      AppColors.brandPrimary,
    ]);
  });

  testWidgets('the wordmark is readable on the dark theme', (tester) async {
    expect(await wordmarkColors(tester, AppTheme.dark), [
      AppColors.darkTextPrimary,
      AppColors.darkBrandPrimary,
    ]);
  });
}
