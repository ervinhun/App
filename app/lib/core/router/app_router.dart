import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPage;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:go_router/go_router.dart';

import 'package:app/core/router/home_shell.dart';
import 'package:app/core/widgets/loading_screen.dart';
import 'package:app/features/auth/data/guest_mode.dart';
import 'package:app/features/auth/presentation/auth_controller.dart';
import 'package:app/features/auth/presentation/login_screen.dart';
import 'package:app/features/auth/presentation/startup_error_screen.dart';
import 'package:app/features/dashboard/presentation/dashboard_screen.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/food/presentation/add_food_screen.dart';
import 'package:app/features/scanning/domain/scanned_product.dart';
import 'package:app/features/scanning/presentation/scan_screen.dart';
import 'package:app/features/notifications/presentation/notifications_bootstrap.dart';
import 'package:app/features/settings/presentation/settings_home.dart';

abstract final class Routes {
  static const splash = '/splash';
  static const login = '/login';
  static const startupError = '/startup-error';
  static const home = '/';

  static const settings = '/settings';

  /// Takes `?storage=fridge|freezer|pantry` for where it goes by default, and
  /// a `ScannedProduct` as `extra` to start filled in.
  static const addFood = '/add-food';

  /// Pops with a `ScannedProduct`.
  static const scan = '/scan';
}

/// Sends signed-out users to the login screen, and signed-in users and guests
/// away from it.
final routerProvider = Provider<GoRouter>((ref) {
  // Re-runs `redirect` whenever the auth state or guest mode changes.
  final authChanges = ValueNotifier<Object>(Object());
  void changed(Object? _, Object? _) => authChanges.value = Object();
  ref.listen(authControllerProvider, changed);
  ref.listen(guestModeProvider, changed);
  ref.onDispose(authChanges.dispose);

  final router = GoRouter(
    // Screens the user went through, as breadcrumbs on Sentry reports.
    observers: [SentryNavigatorObserver()],
    initialLocation: Routes.splash,
    refreshListenable: authChanges,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      final guest = ref.read(guestModeProvider);
      final at = state.matchedLocation;
      // Couldn't check the stored token. The user may still be signed in.
      if (auth.hasError && !auth.hasValue) {
        return at == Routes.startupError ? null : Routes.startupError;
      }
      // Still checking the stored token, or reading guest mode, on startup.
      if ((auth.isLoading && !auth.hasValue) || !guest.hasValue) {
        return at == Routes.splash ? null : Routes.splash;
      }
      final signedIn = auth.value != null || guest.value!;
      if (!signedIn) return at == Routes.login ? null : Routes.login;
      return (at == Routes.login ||
              at == Routes.splash ||
              at == Routes.startupError)
          ? Routes.home
          : null;
    },
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const LoadingScreen()),
      GoRoute(path: Routes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(
        path: Routes.startupError,
        builder: (_, _) => const StartupErrorScreen(),
      ),
      // Outside the shell: full screen, over the navigation bar. It slides
      // in from the right and a swipe from the left edge goes back, on
      // Android too.
      GoRoute(
        path: Routes.addFood,
        pageBuilder: (_, state) => CupertinoPage(
          key: state.pageKey,
          child: AddFoodScreen(
            initialProduct: switch (state.extra) {
              final ScannedProduct p => p,
              _ => null,
            },
            editing: switch (state.extra) {
              final FoodItem item => item,
              _ => null,
            },
            storage:
                StorageLocation.values
                    .asNameMap()[state.uri.queryParameters['storage']] ??
                StorageLocation.fridge,
          ),
        ),
      ),
      GoRoute(path: Routes.scan, builder: (_, _) => const ScanScreen()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) =>
            NotificationsBootstrap(child: HomeShell(shell: shell)),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home,
                builder: (_, _) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.settings,
                builder: (_, _) => const SettingsHome(isTab: true),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
