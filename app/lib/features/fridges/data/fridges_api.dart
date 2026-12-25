import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/core/api/generated/export.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/fridges/domain/fridge_member.dart';
import 'package:app/features/fridges/domain/fridge_space.dart';
import 'package:app/features/notifications/domain/notification_settings.dart';

/// The backend's fridges, with each fridge's containers and expiry
/// notification settings. Throws [ApiException] on failure.
class FridgesApi {
  FridgesApi(Dio dio)
    : _fridges = FridgesClient(dio),
      _containers = ContainersClient(dio),
      _settings = NotificationSettingsClient(dio);

  final FridgesClient _fridges;
  final ContainersClient _containers;
  final NotificationSettingsClient _settings;

  Future<List<FridgeSpace>> mine() => apiCall(() async {
    final fridges = await _fridges.getMine();
    return Future.wait(fridges.map(_withContainers));
  }());

  /// The backend creates a fridge empty, so its containers are added after.
  Future<FridgeSpace> create(String name, List<StorageLocation> storages) =>
      apiCall(() async {
        final fridge = await _fridges.createFridge(
          body: SaveFridgeRequest(name: name),
        );
        try {
          for (final s in storages) {
            await _containers.createContainer(
              fridgeId: fridge.id!,
              body: SaveContainerRequest(name: s.label, type: s.name),
            );
          }
        } catch (_) {
          // Removes the half-made fridge, so trying again can't make a second.
          await _fridges
              .deleteFridge(id: fridge.id!)
              .then<void>((_) {}, onError: (_) {});
          rethrow;
        }
        return _withContainers(fridge);
      }());

  Future<FridgeSpace> join(String inviteCode) => apiCall(
    _fridges
        .join(body: JoinFridgeRequest(inviteCode: inviteCode))
        .then(_withContainers),
  );

  /// Owner only. The old code stops working; members stay.
  Future<FridgeSpace> newInviteCode(String fridgeId) => apiCall(
    _fridges.regenerateInviteCode(id: fridgeId).then(_withContainers),
  );

  /// Owner only.
  Future<FridgeSpace> rename(String fridgeId, String name) => apiCall(
    _fridges
        .updateFridge(
          id: fridgeId,
          body: SaveFridgeRequest(name: name),
        )
        .then(_withContainers),
  );

  /// Owner only. Removes the fridge, its food and its members' access.
  Future<void> delete(String fridgeId) =>
      apiCall(_fridges.deleteFridge(id: fridgeId));

  Future<List<FridgeMember>> members(String fridgeId) => apiCall(
    _fridges
        .getMembers(id: fridgeId)
        .then(
          (members) => [
            for (final m in members)
              FridgeMember(
                userId: m.userId!,
                name: m.displayName ?? '',
                isOwner: m.isOwner ?? false,
                canPut: m.canPut ?? true,
                canUse: m.canUse ?? true,
                accessExpiresAt: m.accessExpiresAt,
              ),
          ],
        ),
  );

  /// Owner only, and not for the owner themselves. All three are set together:
  /// the backend replaces the member's rights, and a null [expiresAt] means no
  /// time limit.
  Future<void> updateMemberRights(
    String fridgeId,
    String userId, {
    required bool canPut,
    required bool canUse,
    required DateTime? expiresAt,
  }) => apiCall(
    _fridges.updateMemberRights(
      id: fridgeId,
      userId: userId,
      body: UpdateMemberRightsRequest(
        canPut: canPut,
        canUse: canUse,
        accessExpiresAt: expiresAt,
      ),
    ),
  );

  /// The owner can remove anyone but themselves; a member can remove only
  /// themselves, which is leaving.
  Future<void> removeMember(String fridgeId, String userId) =>
      apiCall(_fridges.removeMember(id: fridgeId, userId: userId));

  Future<ExpiryThresholds> expiryThresholds(String fridgeId) => apiCall(
    _settings
        .getApiFridgesFridgeIdNotificationSettings(fridgeId: fridgeId)
        .then((response) {
          final settings =
              NotificationSettings.fromNotificationSettingsResponse(response);
          return (
            dangerDays: settings.dangerDaysBefore,
            warningDays: settings.warningDaysBefore,
          );
        }),
  );

  Future<FridgeSpace> _withContainers(FridgeResponse fridge) async {
    final containers = await _containers.getContainers(fridgeId: fridge.id!);
    final types = StorageLocation.values.asNameMap();
    return FridgeSpace(
      id: fridge.id!,
      name: fridge.name!,
      inviteCode: fridge.inviteCode,
      isOwner: fridge.isOwner!,
      canPut: fridge.canPut!,
      createdAt: fridge.createdAt!,
      containers: [
        for (final c in containers)
          // A type the app doesn't know yet shows as a fridge, under its name.
          (types[c.type] ?? StorageLocation.fridge, c.name!),
      ],
    );
  }
}

final fridgesApiProvider = Provider<FridgesApi>(
  (ref) => FridgesApi(ref.watch(dioProvider)),
);
