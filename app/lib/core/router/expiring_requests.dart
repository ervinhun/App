import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Lets a tapped expiry reminder, which is handled outside the My food tab,
/// ask that tab to show what is about to expire. The tab switches to the
/// storage with the soonest food, sorted soonest first, in every category.
final expiringRequestsProvider = NotifierProvider<ExpiringRequests, int>(
  ExpiringRequests.new,
);

class ExpiringRequests extends Notifier<int> {
  @override
  int build() => 0;

  void request() => state++;
}
