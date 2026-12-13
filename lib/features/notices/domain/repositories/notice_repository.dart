import '../entities/notice.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});
  Future<void> markRead(String id);
  Future<void> markUnread(String id);
  Future<int> markAllRead(List<String> ids);
}
