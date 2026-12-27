import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:app/core/storage/hint_storage.dart';
import 'package:app/features/scanning/data/barcode_database_store.dart';
import 'package:app/features/scanning/data/product_lookup.dart';
import 'package:app/features/scanning/domain/scanned_product.dart';
import 'package:app/features/scanning/presentation/barcode_databases_page.dart';
import 'package:app/l10n/generated/app_localizations.dart';

/// Scans a barcode and pops with the [ScannedProduct] it found.
///
/// First use: asks the user to accept the Open Food Facts lookups, then the
/// camera starts (which asks for permission), then offers the country
/// databases.
class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({super.key});

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen>
    with WidgetsBindingObserver {
  final _controller = MobileScannerController(
    formats: const [
      BarcodeFormat.ean13,
      BarcodeFormat.ean8,
      BarcodeFormat.upcA,
      BarcodeFormat.upcE,
    ],
  );
  bool _consented = false;
  bool _busy = false;

  /// Whether a lookup is running, as opposed to the pause after a miss.
  bool _looking = false;
  bool _offeredDatabases = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller.addListener(_offerDatabasesOnce);
    WidgetsBinding.instance.addPostFrameCallback((_) => _askConsent());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  // A controller we pass in is ours to pause: MobileScanner only does it for
  // the controller it makes itself.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_consented) return;
    if (state == AppLifecycleState.resumed) {
      _startCamera();
    } else if (state == AppLifecycleState.inactive) {
      _controller.stop();
    }
  }

  /// Whether this screen is still shown and nothing is on top of it. A late
  /// answer must not pop, push or start the camera for a screen that is gone
  /// or covered: `pop` would close the page underneath instead.
  bool get _onTop => mounted && ModalRoute.of(context)?.isCurrent == true;

  Future<void> _startCamera() async {
    if (!_onTop) return;
    try {
      await _controller.start();
    } on MobileScannerException {
      // The error view (denied permission, no camera) shows it.
    }
  }

  Future<void> _askConsent() async {
    final l10n = AppLocalizations.of(context);
    final hints = ref.read(hintStorageProvider);
    var ok = await hints.scanConsentGiven();
    if (!ok && mounted) {
      ok =
          await showDialog<bool>(
            context: context,
            barrierDismissible: false,
            builder: (context) => AlertDialog(
              title: Text(l10n.scanConsentTitle),
              content: Text(l10n.scanConsentBody),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(l10n.cancel),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(l10n.scanConsentAccept),
                ),
              ],
            ),
          ) ??
          false;
      if (ok) await hints.markScanConsentGiven();
    }
    if (!mounted || !_onTop) return;
    if (ok) {
      setState(() => _consented = true);
    } else {
      context.pop();
    }
  }

  /// Once the camera runs, which means the permission is granted.
  Future<void> _offerDatabasesOnce() async {
    if (_offeredDatabases || !_controller.value.isRunning) return;
    _offeredDatabases = true;
    final hints = ref.read(hintStorageProvider);
    if (await hints.scanDatabasesOffered()) return;
    if (!_onTop) return;
    await hints.markScanDatabasesOffered();
    if ((await ref.read(barcodeDatabaseStoreProvider).installed()).isEmpty &&
        _onTop) {
      await _openDatabases();
    }
  }

  Future<void> _openDatabases() async {
    // Nothing may scan while the page is on top.
    await _controller.stop();
    if (!mounted) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => const BarcodeDatabasesPage()),
    );
    if (!mounted) return;
    await _startCamera();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    final l10n = AppLocalizations.of(context);
    final barcode = capture.barcodes.firstOrNull;
    final raw = barcode?.rawValue;
    if (_busy || raw == null || !_onTop) return;
    final code = barcode!.format == BarcodeFormat.upcE && raw.length == 8
        ? upcEToUpcA(raw)
        : raw;
    setState(() {
      _busy = true;
      _looking = true;
    });
    String? problem;
    try {
      if (!isProductBarcode(code)) {
        problem = l10n.scanNotProduct;
      } else {
        final product = await ref.read(productLookupProvider).find(code);
        if (!mounted) return;
        if (!_onTop) {
          // Something opened over the scanner meanwhile; free it for later.
          setState(() {
            _busy = false;
            _looking = false;
          });
          return;
        }
        if (product != null) {
          context.pop(product);
          return;
        }
        problem = l10n.scanNotFound(code);
      }
    } on DioException {
      problem = l10n.scanOffline;
    } catch (e) {
      debugPrint('Barcode lookup failed: $e');
      problem = l10n.scanFailed(code);
    }
    if (!mounted) return;
    setState(() => _looking = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(problem)));
    // Let the user move the camera away before the same barcode scans again.
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scanTitle),
        actions: [
          IconButton(
            tooltip: l10n.barcodeDatabases,
            icon: const Icon(LucideIcons.database),
            onPressed: _busy ? null : _openDatabases,
          ),
        ],
      ),
      body: !_consented
          ? const SizedBox.expand()
          : Stack(
              fit: StackFit.expand,
              children: [
                MobileScanner(
                  controller: _controller,
                  onDetect: _onDetect,
                  errorBuilder: (context, error) => CameraErrorView(
                    denied:
                        error.errorCode ==
                        MobileScannerErrorCode.permissionDenied,
                    onRetry: _startCamera,
                  ),
                ),
                if (_looking) const Center(child: CircularProgressIndicator()),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        l10n.scanAttribution,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

/// What the scan page shows when the camera can't start.
@visibleForTesting
class CameraErrorView extends StatelessWidget {
  const CameraErrorView({
    super.key,
    required this.denied,
    required this.onRetry,
    this.onOpenSettings = openAppSettings,
  });

  final bool denied;
  final VoidCallback onRetry;

  /// Where to turn the permission back on; only offered when [denied].
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Text(
              denied ? l10n.cameraDenied : l10n.cameraFailed,
              textAlign: TextAlign.center,
            ),
            if (denied)
              FilledButton(
                onPressed: onOpenSettings,
                child: Text(l10n.openSettings),
              ),
            TextButton(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}
