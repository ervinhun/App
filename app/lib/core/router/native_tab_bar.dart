import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/theme/app_colors.dart';

/// A tab, or the action beside the tabs, in the navigation bar.
class NativeTab {
  const NativeTab({
    required this.label,
    required this.symbol,
    required this.icon,
  });

  final String label;

  /// The SF Symbol iOS shows, e.g. `gearshape`.
  final String symbol;

  /// What Flutter shows where it draws the bar itself.
  final IconData icon;

  Map<String, Object> toMap() => {'label': label, 'symbol': symbol};
}

/// UIKit's tab bar, shown through a platform view (ios/Runner/
/// NativeTabBar.swift), so it looks and behaves like any iOS app's: from
/// iOS 26 the floating Liquid Glass bar, with [action] as its separate round
/// button; earlier the classic bar, with [action] as its last item.
///
/// iOS only. It sizes itself to the bar UIKit lays out.
class NativeTabBar extends StatefulWidget {
  const NativeTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.action,
    required this.onSelected,
    required this.onAction,
  });

  final List<NativeTab> tabs;
  final int selectedIndex;
  final NativeTab action;
  final ValueChanged<int> onSelected;
  final VoidCallback onAction;

  static const viewType = 'fridgefriend/tab_bar';

  @override
  State<NativeTabBar> createState() => _NativeTabBarState();
}

class _NativeTabBarState extends State<NativeTabBar> {
  MethodChannel? _channel;

  /// The height UIKit gave the bar, safe area included. Until it says, the
  /// classic bar's.
  double? _height;

  void _created(int id) {
    _channel = MethodChannel('${NativeTabBar.viewType}/$id')
      ..setMethodCallHandler((call) async {
        switch (call.method) {
          case 'selected':
            widget.onSelected(call.arguments as int);
          case 'action':
            widget.onAction();
          case 'height':
            final height = (call.arguments as num).toDouble();
            if (mounted && height != _height) setState(() => _height = height);
        }
      });
  }

  @override
  void didUpdateWidget(NativeTabBar old) {
    super.didUpdateWidget(old);
    if (widget.selectedIndex != old.selectedIndex) {
      _channel?.invokeMethod<void>('select', widget.selectedIndex);
    }
  }

  @override
  void dispose() {
    _channel?.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: _height ?? 49 + MediaQuery.viewPaddingOf(context).bottom,
    child: UiKitView(
      viewType: NativeTabBar.viewType,
      creationParams: {
        'tabs': [for (final tab in widget.tabs) tab.toMap()],
        'action': widget.action.toMap(),
        'selected': widget.selectedIndex,
        'tint': AppColors.brandPrimary.toARGB32(),
      },
      creationParamsCodec: const StandardMessageCodec(),
      onPlatformViewCreated: _created,
    ),
  );
}
