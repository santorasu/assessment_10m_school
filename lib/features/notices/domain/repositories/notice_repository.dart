import '../entities/notice.dart';

/// Domain contract. The data layer implements it; presentation only ever
/// sees this interface.
abstract interface class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});
  Future<void> markRead(String id);
  Future<void> markUnread(String id);
  Future<int> markAllRead(List<String> ids);
}
