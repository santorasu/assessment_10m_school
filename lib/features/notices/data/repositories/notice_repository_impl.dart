import 'package:dio/dio.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/local_read_state_store.dart';
import '../models/notice_dto.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this._dio, required this._store});

  final Dio _dio;
  final LocalReadStateStore _store;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      final raw = (response.data?['notices'] as List<dynamic>? ?? const []);
      final localFlags = _store.readFlags();
      return raw
          .map(
            (json) =>
                NoticeDto.fromJson(Map<String, dynamic>.from(json as Map)),
          )
          .map((dto) {
            final entity = dto.toEntity();
            // Local flags win over the freshly-seeded mock API after restart.
            final local = localFlags[entity.id];
            return local == null ? entity : entity.copyWith(isRead: local);
          })
          .where((notice) => !unreadOnly || !notice.isRead)
          .toList();
    } on DioException {
      throw const NetworkFailure();
    }
  }

  @override
  Future<void> markRead(String id) => _saveFlag(id, true);

  @override
  Future<void> markUnread(String id) => _saveFlag(id, false);

  Future<void> _saveFlag(String id, bool isRead) async {
    try {
      await _dio.post<Map<String, dynamic>>(
        '/notices/$id/${isRead ? 'read' : 'unread'}',
      );
      await _store.saveFlag(id, isRead);
    } on DioException {
      throw const SaveFailure();
    }
  }

  @override
  Future<int> markAllRead(List<String> ids) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      final updated = (response.data?['updated'] as num?)?.toInt() ?? 0;
      await _store.saveAll(ids, true);
      return updated;
    } on DioException {
      throw const SaveFailure();
    }
  }
}
