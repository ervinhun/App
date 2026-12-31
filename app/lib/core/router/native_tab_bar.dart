import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:app/core/theme/app_palette.dart';

/// A tab, or the action beside the tabs, in the navigation bar.
class NativeTab {
  const NativeTab({required this.label, required this.icon});

  final String label;

  /// A Lucide icon, which iOS draws from the same font.
  final IconData icon;

  Map<String, Object> toMap() => {'label': label, 'icon': icon.codePoint};
}

/// The floating bar made of UIKit's own parts, through a platform view
/// (ios/Runner/NativeTabBar.swift): the tabs in a UITabBar on a capsule, and
/// [action] as a round button beside it, laid out as Flutter draws the bar
/// elsewhere. From iOS 26 both are Liquid Glass.
///
/// iOS only.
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

  void _created(int id) {
    _channel = MethodChannel('${NativeTabBar.viewType}/$id')
      ..setMethodCallHandler((call) async {
        switch (call.method) {
          case 'selected':
            widget.onSelected(call.arguments as int);
            // UIKit has already marked the tab. If the parent kept another
            // one (Settings opens a sheet), put the mark back.
            WidgetsBinding.instance.addPostFrameCallback(
              (_) =>
                  _channel?.invokeMethod<void>('select', widget.selectedIndex),
            );
          case 'action':
            widget.onAction();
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
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 12),
      child: SizedBox(
        height: 60,
        child: UiKitView(
          viewType: NativeTabBar.viewType,
          creationParams: {
            'tabs': [for (final tab in widget.tabs) tab.toMap()],
            'action': widget.action.toMap(),
            'selected': widget.selectedIndex,
            'tint': context.palette.brandPrimary.toARGB32(),
            // The icon on the Add button, and the capsule behind the tabs.
            'onTint': context.palette.surface.toARGB32(),
            'capsule': context.palette.surface.toARGB32(),
            'dark': Theme.of(context).brightness == Brightness.dark,
            // The fonts Flutter draws the bar with elsewhere, so the icons
            // and labels look the same.
            'iconFont': 'packages/lucide_icons_flutter/assets/lucide.ttf',
            'labelFont': 'assets/fonts/Nunito-Variable.ttf',
          },
          creationParamsCodec: const StandardMessageCodec(),
          onPlatformViewCreated: _created,
        ),
      ),
    ),
  );
}
