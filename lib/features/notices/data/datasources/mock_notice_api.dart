import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../../core/debug/debug_flags.dart';
import 'mock_notice_data.dart';

/// A Dio [HttpClientAdapter] that behaves like the brief's mock API:
///
/// - `GET /notices` → `{ server_time, notices: [...] }` after [loadDelay]
///   (5 seconds by default, so skeleton loading is clearly visible).
/// - `GET /notices?filter=unread` → only unread notices.
/// - `POST /notices/{id}/read` → `{ id, is_read: true }`
/// - `POST /notices/{id}/unread` → `{ id, is_read: false }` (swipe bonus)
/// - `POST /notices/read-all` → `{ updated: <count> }`
///
/// Read flags live in memory here, so the next GET returns the new state.
/// Failures are deterministic via [DebugFlags] — never random.
class MockNoticeApiAdapter implements HttpClientAdapter {
  MockNoticeApiAdapter({
    required this.debugFlags,
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 600),
    List<Map<String, dynamic>>? seed,
  }) : _notices = (seed ?? mockNoticesJson)
           .map((json) => Map<String, dynamic>.from(json))
           .toList();

  final DebugFlags debugFlags;
  final Duration loadDelay;
  final Duration saveDelay;
  final List<Map<String, dynamic>> _notices;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path.endsWith('/notices')) {
      await Future<void>.delayed(loadDelay);
      if (debugFlags.consumeFailNextLoad()) {
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: 'Mock load failure (debug switch)',
        );
      }
      final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
      final notices = debugFlags.emptyResponse
          ? const <Map<String, dynamic>>[]
          : _notices
                .where((n) => !unreadOnly || n['is_read'] == false)
                .toList();
      return _json(options, {
        'server_time': DateTime.now().toIso8601String(),
        'notices': notices,
      });
    }

    if (method == 'POST') {
      await Future<void>.delayed(saveDelay);
      if (debugFlags.consumeFailNextSave()) {
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: 'Mock save failure (debug switch)',
        );
      }
      if (path.endsWith('/notices/read-all')) {
        var updated = 0;
        for (final notice in _notices) {
          if (notice['is_read'] == false) {
            notice['is_read'] = true;
            updated++;
          }
        }
        return _json(options, {'updated': updated});
      }
      final match = RegExp(r'/notices/([^/]+)/(read|unread)$').firstMatch(path);
      if (match != null) {
        final id = match.group(1)!;
        final isRead = match.group(2) == 'read';
        final notice = _notices.where((n) => n['id'] == id).firstOrNull;
        if (notice == null) {
          return _json(options, {'error': 'not found'}, statusCode: 404);
        }
        notice['is_read'] = isRead;
        return _json(options, {'id': id, 'is_read': isRead});
      }
    }

    return _json(options, {'error': 'unknown route'}, statusCode: 404);
  }

  ResponseBody _json(
    RequestOptions options,
    Map<String, dynamic> body, {
    int statusCode = 200,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
