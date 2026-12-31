import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:app/core/api/api_client.dart';
import 'package:app/features/food/domain/food_item.dart';
import 'package:app/features/fridges/data/fridges_api.dart';

/// Creates fridge "f1"; adding its freezer fails.
class _Backend implements HttpClientAdapter {
  final requests = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add('${options.method} ${options.path}');
    if (options.path == '/api/fridges') {
      return ResponseBody.fromString(
        jsonEncode({'id': 'f1', 'name': 'Home'}),
        201,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    final freezer = options.data is Map && options.data['type'] == 'freezer';
    if (freezer) return ResponseBody.fromString('', 500);
    return ResponseBody.fromString(
      jsonEncode({'id': 'c1', 'type': 'fridge', 'name': 'Fridge'}),
      201,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('a fridge whose containers fail is removed again', () async {
    final backend = _Backend();
    final api = FridgesApi(Dio()..httpClientAdapter = backend);

    await expectLater(
      api.create('Home', [StorageLocation.fridge, StorageLocation.freezer]),
      throwsA(isA<ApiException>()),
    );
    expect(backend.requests, [
      'POST /api/fridges',
      'POST /api/fridges/f1/containers',
      'POST /api/fridges/f1/containers',
      'DELETE /api/fridges/f1',
    ]);
  });

  test(
    'a container of a type the app does not know shows as a fridge',
    () async {
      final api = FridgesApi(Dio()..httpClientAdapter = _Containers());

      final space = await api.mine();

      expect(space.single.containers, [
        (StorageLocation.freezer, 'Freezer'),
        (StorageLocation.fridge, 'Wine cooler'),
      ]);
    },
  );

  test('a member keeps their rights and time limit', () async {
    final api = FridgesApi(Dio()..httpClientAdapter = _Members());
    final ben = (await api.members('f1')).single;
    expect(ben.canPut, isFalse);
    expect(ben.canUse, isTrue);
    expect(ben.accessExpiresAt, DateTime.utc(2030, 5, 1));
  });
}

/// One fridge, "f1", with a freezer and a wine cooler.
class _Containers implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    jsonEncode(switch (options.path) {
      '/api/fridges' => [
        {
          'id': 'f1',
          'name': 'Home',
          'isOwner': true,
          'canPut': true,
          'createdAt': '2026-11-16T12:00:00Z',
        },
      ],
      _ => [
        {'type': 'freezer', 'name': 'Freezer'},
        {'type': 'wine-cooler', 'name': 'Wine cooler'},
      ],
    }),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

/// Answers any request with one member who may not add food, until 2030-05-01.
class _Members implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    jsonEncode([
      {
        'userId': 'ben',
        'displayName': 'Ben',
        'isOwner': false,
        'canPut': false,
        'canUse': true,
        'accessExpiresAt': '2030-05-01T00:00:00Z',
      },
    ]),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}
