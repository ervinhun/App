import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'package:app/core/router/app_router.dart';
import 'package:app/features/scanning/domain/scanned_product.dart';

bool _scanOpen = false;

/// Opens the scan screen and returns what was scanned, or null. A second call
/// while it is open (double tap, long press) must not stack two scan screens
/// on one camera.
Future<ScannedProduct?> scanProduct(BuildContext context) async {
  if (_scanOpen) return null;
  _scanOpen = true;
  return context
      .push<ScannedProduct>(Routes.scan)
      .whenComplete(() => _scanOpen = false);
}
