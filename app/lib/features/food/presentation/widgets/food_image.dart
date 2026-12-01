import 'package:material_ui/material_ui.dart';

/// A food's photo, filling its box, or [fallback] when the type has none.
class FoodImage extends StatelessWidget {
  const FoodImage(
    this.path, {
    required this.fallback,
    required this.semanticLabel,
    super.key,
  });

  final String path;
  final Widget fallback;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) => Image.asset(
    path,
    fit: BoxFit.cover,
    semanticLabel: semanticLabel,
    errorBuilder: (_, _, _) => fallback,
  );
}
