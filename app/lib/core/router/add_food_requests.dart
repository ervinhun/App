import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Lets the Add button in the navigation bar, which is outside the My food
/// tab, ask that tab to add food. The tab opens the add screen for the
/// storage it shows, and offers to undo once something is added.
final addFoodRequestsProvider = NotifierProvider<AddFoodRequests, int>(
  AddFoodRequests.new,
);

class AddFoodRequests extends Notifier<int> {
  @override
  int build() => 0;

  void request() => state++;
}
