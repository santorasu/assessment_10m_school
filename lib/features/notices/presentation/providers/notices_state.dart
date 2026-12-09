import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notices_state.freezed.dart';

enum NoticeFilter { all, unread }

@freezed
abstract class NoticesState with _$NoticesState {
  const factory NoticesState({
    @Default(<Notice>[]) List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter filter,
    NoticeCategory? category,
    String? expandedId,

    /// Ids with an in-flight save; also the double-tap guard.
    @Default(<String>{}) Set<String> pendingIds,
    @Default(false) bool markingAll,
  }) = _NoticesState;

  const NoticesState._();

  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get visibleNotices => notices.where((notice) {
    if (filter == NoticeFilter.unread && notice.isRead) return false;
    if (category != null && notice.category != category) return false;
    return true;
  }).toList();
}
