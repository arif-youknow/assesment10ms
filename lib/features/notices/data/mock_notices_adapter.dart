import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

/// A tiny fake server plugged into Dio. Read flags live in memory here.
class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter({
    required this.consumeLoadFailure,
    required this.consumeSaveFailure,
  });

  static const getLatency = Duration(seconds: 5);
  static const saveLatency = Duration(milliseconds: 600);

  final bool Function() consumeLoadFailure;
  final bool Function() consumeSaveFailure;

  List<Map<String, dynamic>>? _notices;

  Future<List<Map<String, dynamic>>> _load() async {
    if (_notices != null) return _notices!;
    final raw = await rootBundle.loadString('assets/mock/notices.json');
    final list = (jsonDecode(raw) as Map<String, dynamic>)['notices'] as List;
    return _notices = [for (final e in list) Map<String, dynamic>.from(e as Map)];
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isGet = options.method == 'GET';
    final shouldFail = isGet ? consumeLoadFailure() : consumeSaveFailure();
    await Future<void>.delayed(isGet ? getLatency : saveLatency);
    if (shouldFail) return _json({'error': 'mock_failure'}, 500);

    final notices = await _load();
    final path = options.path;

    if (isGet && path == '/notices') {
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      return _json({
        'server_time': DateTime.now().toIso8601String(),
        // To see the empty state, return `const []` here instead.
        'notices': [
          for (final n in notices)
            if (!unreadOnly || n['is_read'] == false) n,
        ],
      });
    }

    if (path == '/notices/read-all') {
      var updated = 0;
      for (final n in notices) {
        if (n['is_read'] == false) {
          n['is_read'] = true;
          updated++;
        }
      }
      return _json({'updated': updated});
    }

    final match = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (match != null) {
      final id = match.group(1);
      for (final n in notices) {
        if (n['id'] == id) {
          n['is_read'] = true;
          return _json({'id': id, 'is_read': true});
        }
      }
    }
    return _json({'error': 'not_found'}, 404);
  }

  ResponseBody _json(Map<String, dynamic> body, [int status = 200]) =>
      ResponseBody.fromString(
        jsonEncode(body),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );

  @override
  void close({bool force = false}) {}
}
