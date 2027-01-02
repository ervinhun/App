/// The main groups the type picker sorts the backend's product categories
/// into, in the order it lists them. A category not listed here, e.g. a new
/// or user-made one, is in [other].
enum FoodGroup {
  meatFish(['Meat', 'Poultry', 'Fish & Seafood', 'Deli & Leftovers']),
  dairyEggs(['Dairy & Eggs']),
  fruitVeg(['Fruit', 'Vegetables', 'Plant Proteins']),
  breadGrains(['Bakery', 'Grains, Beans & Pasta']),
  cupboard([
    'Baking & Cooking',
    'Sauces & Condiments',
    'Herbs & Spices',
    'Nuts & Seeds',
    'Canned & Jarred',
    'Snacks & Sweets',
  ]),
  drinks(['Drinks']),
  other(['Frozen', 'Baby Food']);

  const FoodGroup(this.categories);

  final List<String> categories;

  static FoodGroup of(String category) => values.firstWhere(
    (group) => group.categories.contains(category),
    orElse: () => other,
  );
}
