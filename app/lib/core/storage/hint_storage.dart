import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers which one-time tips the user has already seen.
class HintStorage {
  HintStorage([SharedPreferencesAsync? prefs]) : _prefs = prefs;

  static const _swipeHintKey = 'swipe_hint_done';
  static const _scanConsentKey = 'scan_open_food_facts_consent';
  static const _scanDatabasesOfferedKey = 'scan_databases_offered';

  SharedPreferencesAsync? _prefs;
  SharedPreferencesAsync get _store => _prefs ??= SharedPreferencesAsync();

  /// Whether the user has swiped a food card, or closed the tip about it.
  ///
  /// If preferences can't be read, says yes: better to skip a tip than to
  /// show it on every launch.
  Future<bool> swipeHintDone() async {
    try {
      return await _store.getBool(_swipeHintKey) ?? false;
    } catch (e) {
      debugPrint('Could not read the swipe hint flag: $e');
      return true;
    }
  }

  Future<void> markSwipeHintDone() async {
    try {
      await _store.setBool(_swipeHintKey, true);
    } catch (e) {
      debugPrint('Could not save the swipe hint flag: $e');
    }
  }

  /// Whether the user agreed to barcodes being looked up on Open Food Facts.
  /// Unlike a tip, consent isn't assumed when preferences can't be read.
  Future<bool> scanConsentGiven() => _flag(_scanConsentKey);

  Future<void> markScanConsentGiven() => _setFlag(_scanConsentKey);

  /// Whether the user has been offered the country databases on the scan page.
  Future<bool> scanDatabasesOffered() => _flag(_scanDatabasesOfferedKey);

  Future<void> markScanDatabasesOffered() => _setFlag(_scanDatabasesOfferedKey);

  Future<bool> _flag(String key) async {
    try {
      return await _store.getBool(key) ?? false;
    } catch (e) {
      debugPrint('Could not read $key: $e');
      return false;
    }
  }

  Future<void> _setFlag(String key) async {
    try {
      await _store.setBool(key, true);
    } catch (e) {
      debugPrint('Could not save $key: $e');
    }
  }
}

final hintStorageProvider = Provider<HintStorage>((ref) => HintStorage());
