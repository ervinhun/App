import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/features/food/domain/food_item.dart';

/// What the fridge holds the first time the app runs: see
/// `FoodStore.seedOnce`. It is never sent to the backend.
///
/// Nothing for now: the app shows only real food, what the user adds and what
/// the backend has. Example food for trying the app as a guest would go here.
final initialFoodProvider = Provider<List<FoodItem>>((ref) => const []);
