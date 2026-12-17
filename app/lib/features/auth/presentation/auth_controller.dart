import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/core/api/generated/export.dart';
import 'package:app/core/auth/token_storage.dart';
import 'package:app/core/device/phone_model.dart';
import 'package:app/features/auth/data/apple_auth.dart';
import 'package:app/features/auth/data/google_auth.dart';
import 'package:app/features/auth/data/guest_mode.dart';
import 'package:app/features/food/data/food_store.dart';

/// Who is signed in: `null` when signed out, loading while a stored token is
/// checked on startup.
///
/// Offline, or while the backend is down, a stored session counts as signed in,
/// as the user it was for: the app works offline, and the backend checks the
/// token again on the next request that reaches it.
///
/// Sign-in methods throw [ApiException] (or a Google SDK error) on failure and
/// leave the state unchanged, so screens can show the error themselves.
class AuthController extends AsyncNotifier<UserDto?> {
  TokenStorage get _tokens => ref.read(tokenStorageProvider);
  AuthClient get _api => ref.read(authClientProvider);
  AuthClient get _signIn => ref.read(signInClientProvider);

  /// Sent with every sign-in and stored on the backend's session.
  String get _platform => defaultTargetPlatform.name.toLowerCase();

  Future<String?> get _phoneModel => ref.read(phoneModelProvider.future);

  @override
  Future<UserDto?> build() async {
    await _tokens.migrateAccessibility();
    if (await _tokens.read() == null) return null;
    try {
      final user = await apiCall(_api.me());
      await _tokens.writeUser(user);
      return user;
    } on ApiException catch (e) {
      // The session ended, or the account was deleted.
      if (e.isUnauthorized) {
        await _tokens.clear();
        return null;
      }
      if (await _tokens.readUser() case final user?) return user;
      rethrow;
    }
  }

  Future<void> signInWithPassword(String email, String password) async =>
      _start(
        'password',
        await apiCall(
          _signIn.login(
            body: LoginRequest(
              email: email.trim(),
              password: password,
              phoneModel: await _phoneModel,
              platform: _platform,
            ),
          ),
        ),
      );

  Future<void> register({
    required String email,
    required String password,
    required String displayName,
  }) async => _start(
    'password',
    await apiCall(
      _signIn.register(
        body: RegisterRequest(
          email: email.trim(),
          password: password,
          displayName: displayName.trim(),
          phoneModel: await _phoneModel,
          platform: _platform,
        ),
      ),
    ),
  );

  /// Returns false if the user closed Google's account picker.
  Future<bool> signInWithGoogle() async {
    final credential = await ref.read(googleAuthProvider).signIn();
    if (credential == null) return false;
    await _start(
      'google',
      await apiCall(
        _signIn.externalLogin(
          body: ExternalLoginRequest(
            provider: 'google',
            idToken: credential.idToken,
            displayName: credential.displayName,
            phoneModel: await _phoneModel,
            platform: _platform,
          ),
        ),
      ),
    );
    return true;
  }

  /// Returns false if the user closed Apple's sheet.
  Future<bool> signInWithApple() async {
    final credential = await ref.read(appleAuthProvider).signIn();
    if (credential == null) return false;
    await _start(
      'apple',
      await apiCall(
        _signIn.externalLogin(
          body: ExternalLoginRequest(
            provider: 'apple',
            idToken: credential.idToken,
            displayName: credential.displayName,
            phoneModel: await _phoneModel,
            platform: _platform,
          ),
        ),
      ),
    );
    return true;
  }

  /// Ends the backend session too, then signs out here even if that failed.
  Future<void> signOut() async {
    if (await _tokens.read() != null) {
      try {
        await apiCall(_api.logout());
      } on ApiException {
        // Offline or already signed out: the local sign-out below still happens.
      }
    }
    await endSession();
  }

  /// Signs out on this device only, for when the backend already ended the
  /// session. Unlike [signOut] it sends no request, so `AuthInterceptor` can
  /// call it while a refresh is in flight.
  ///
  /// The food stays on the phone, with its changes not uploaded yet, for
  /// using the app offline as a guest; see `FoodStore.claimFor` for what the
  /// next sign-in does with it.
  Future<void> endSession() async {
    final google = ref.read(googleAuthProvider);
    try {
      await ref.read(foodStoreProvider).markSignedOut();
    } catch (e, st) {
      // Signing out still happens. The food on the phone, and what a guest
      // adds to it, then just stays the last account's.
      debugPrint('Could not mark the food as signed out: $e\n$st');
    }
    await _tokens.clear();
    state = const AsyncData(null);
    // Cancels a startup check still running, whose late result would undo this.
    ref.invalidateSelf();
    await google.signOut();
  }

  /// Shows a changed display name or e-mail without signing in again.
  void updateUser(UserDto user) => state = AsyncData(user);

  Future<void> _start(String method, AuthResponse session) async {
    await _tokens.writeSignInMethod(method);
    await _tokens.write(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    await _tokens.writeUser(session.user);
    await ref.read(guestModeProvider.notifier).leave();
    state = AsyncData(session.user);
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, UserDto?>(
  AuthController.new,
);
