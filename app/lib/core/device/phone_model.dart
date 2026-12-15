import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A readable model name ("Pixel 8", "iPhone 15 Pro") sent at sign-in, so the
/// Devices list can tell the sessions apart. Null when it can't be read.
final phoneModelProvider = FutureProvider<String?>((ref) async {
  try {
    final info = DeviceInfoPlugin();
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => await info.androidInfo.then(
        // `model` alone is often a code like "SM-S911B".
        (a) => a.model.toLowerCase().startsWith(a.manufacturer.toLowerCase())
            ? a.model
            : '${a.manufacturer} ${a.model}',
      ),
      TargetPlatform.iOS => await info.iosInfo.then((i) => i.modelName),
      _ => null,
    };
  } catch (_) {
    return null; // the name is cosmetic: never block a sign-in on it
  }
});
