/// Someone in a fridge space.
class FridgeMember {
  const FridgeMember({
    required this.userId,
    required this.name,
    required this.isOwner,
    required this.canPut,
    required this.canUse,
    required this.accessExpiresAt,
  });

  final String userId;
  final String name;
  final bool isOwner;

  /// May add food.
  final bool canPut;

  /// May use and remove food.
  final bool canUse;

  /// When their access ends; null if it doesn't.
  final DateTime? accessExpiresAt;
}
