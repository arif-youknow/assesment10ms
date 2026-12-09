import 'package:dio/dio.dart';

import '../domain/notice.dart';
import '../domain/notices_failure.dart';
import '../domain/notices_repository.dart';
import 'notices_local_store.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl(this._dio, this._store);

  final Dio _dio;
  final NoticesLocalStore _store;

  @override
  Future<List<Notice>> fetchNotices() async {
    try {
      final res = await _dio.get<Map<String, dynamic>>('/notices');
      final readIds = _store.readIds();
      final list = res.data!['notices'] as List;
      return [
        for (final json in list)
          _withLocalRead(Notice.fromJson(json as Map<String, dynamic>), readIds),
      ];
    } catch (_) {
      throw const NoticesFailure();
    }
  }

  Notice _withLocalRead(Notice n, Set<String> readIds) =>
      readIds.contains(n.id) ? n.copyWith(isRead: true) : n;

  @override
  Future<void> markRead(String id) async {
    try {
      await _dio.post<void>('/notices/$id/read');
      await _store.addRead([id]);
    } catch (_) {
      throw const NoticesFailure();
    }
  }

  @override
  Future<void> markAllRead(List<String> ids) async {
    try {
      await _dio.post<void>('/notices/read-all');
      await _store.addRead(ids);
    } catch (_) {
      throw const NoticesFailure();
    }
  }
}
