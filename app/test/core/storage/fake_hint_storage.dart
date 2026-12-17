import 'package:app/core/storage/hint_storage.dart';

class FakeHintStorage extends HintStorage {
  FakeHintStorage({
    this.swipeDone = false,
    this.scanConsent = false,
    this.databasesOffered = false,
  });

  bool swipeDone;
  bool scanConsent;
  bool databasesOffered;

  @override
  Future<bool> swipeHintDone() async => swipeDone;

  @override
  Future<void> markSwipeHintDone() async => swipeDone = true;

  @override
  Future<bool> scanConsentGiven() async => scanConsent;

  @override
  Future<void> markScanConsentGiven() async => scanConsent = true;

  @override
  Future<bool> scanDatabasesOffered() async => databasesOffered;

  @override
  Future<void> markScanDatabasesOffered() async => databasesOffered = true;
}
