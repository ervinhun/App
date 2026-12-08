import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/features/food/data/sample_food.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/fridges/data/fridge_spaces_controller.dart';

/// The food in one fridge space, as the user changes it.
///
/// Changes are kept in memory only, until the backend has an items endpoint.
/// For Undo, the screen keeps the food from before a change, for [undoTo].
class FoodItemsController extends Notifier<List<FoodItem>> {
  FoodItemsController(this.spaceId);

  final String spaceId;

  // Sample food in the user's first (oldest) fridge space only. Read, not
  // watched, so adding a space doesn't reset it.
  @override
  List<FoodItem> build() =>
      ref.read(fridgeSpacesProvider).value?.all.firstOrNull?.id == spaceId
      ? ref.watch(initialFoodProvider)
      : const [];

  void add(FoodItem item) => state = [...state, item];

  /// Puts [item] in place of the item with the same id.
  void replace(FoodItem item) => state = [
    for (final existing in state) existing.id == item.id ? item : existing,
  ];

  /// Takes out what [test] matches, and returns the food before, for [undoTo].
  List<FoodItem> removeWhere(bool Function(FoodItem) test) {
    final before = state;
    state = [...state.where((item) => !test(item))];
    return before;
  }

  void undoTo(List<FoodItem> before) => state = before;
}

/// The food in the fridge space with this id. Kept while the user switches
/// between spaces, so each one keeps its own changes.
final spaceFoodProvider =
    NotifierProvider.family<FoodItemsController, List<FoodItem>, String>(
      FoodItemsController.new,
    );

/// The food in the current fridge space, read-only (e.g. for notifications).
final foodItemsProvider = Provider<List<FoodItem>>((ref) {
  final id = ref.watch(fridgeSpacesProvider).value?.current?.id;
  return id == null ? const [] : ref.watch(spaceFoodProvider(id));
});
