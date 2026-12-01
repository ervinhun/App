import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/core/api/api_client.dart';

/// A signed-in device: one backend session.
class DeviceSession {
  const DeviceSession({
    required this.id,
    required this.platform,
    this.deviceName,
    this.lastUsedAt,
    this.isCurrent = false,
  });

  factory DeviceSession.fromJson(Map<String, Object?> json) => DeviceSession(
    id: json['id'] as String,
    platform: (json['platform'] as String?) ?? '',
    deviceName: json['deviceName'] as String?,
    lastUsedAt: DateTime.tryParse('${json['lastUsedAt']}'),
    isCurrent: json['isCurrent'] == true,
  );

  final String id;
  final String platform;
  final String? deviceName;
  final DateTime? lastUsedAt;
  final bool isCurrent;
}

/// Account endpoints the backend does not have yet. Written by hand, so replace
/// it with the generated client once the OpenAPI document lists them.
/// The routes below are assumptions: change them to match the backend.
class AccountApi {
  AccountApi(this._dio);

  final Dio _dio;

  Future<void> changeDisplayName(String displayName) => apiCall(
    _dio.put<void>('/api/Auth/DisplayName', data: {'displayName': displayName}),
  );

  Future<void> changeEmail(String email, String currentPassword) => apiCall(
    _dio.put<void>(
      '/api/Auth/Email',
      data: {'email': email, 'currentPassword': currentPassword},
    ),
  );

  Future<void> changePassword(String currentPassword, String newPassword) =>
      apiCall(
        _dio.put<void>(
          '/api/Auth/Password',
          data: {
            'currentPassword': currentPassword,
            'newPassword': newPassword,
          },
        ),
      );

  /// Erases the account. [confirmation] is the word the user typed;
  /// [currentPassword] is only needed for password accounts.
  Future<void> deleteAccount(String confirmation, String? currentPassword) =>
      apiCall(
        _dio.delete<void>(
          '/api/Auth/Account',
          data: {
            'confirmation': confirmation,
            'currentPassword': ?currentPassword,
          },
        ),
      );

  Future<List<DeviceSession>> sessions() async {
    final res = await apiCall(_dio.get<List<dynamic>>('/api/Auth/Sessions'));
    return [
      for (final s in res.data ?? const [])
        DeviceSession.fromJson((s as Map).cast<String, Object?>()),
    ];
  }

  Future<void> logOutSession(String id) =>
      apiCall(_dio.delete<void>('/api/Auth/Sessions/$id'));
}

final accountApiProvider = Provider<AccountApi>(
  (ref) => AccountApi(ref.watch(dioProvider)),
);

final sessionsProvider = FutureProvider.autoDispose<List<DeviceSession>>(
  (ref) => ref.watch(accountApiProvider).sessions(),
);
