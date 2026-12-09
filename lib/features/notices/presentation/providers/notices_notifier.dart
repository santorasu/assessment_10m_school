import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/providers.dart';
import '../../domain/entities/notice.dart';
import 'notices_state.dart';

part 'notices_notifier.g.dart';

/// Result of an optimistic save, so the UI can show a kind snackbar with
/// Retry instead of a raw error.
/// Disable Riverpod's automatic retry so the error state stays visible
/// until the user taps Retry.
Duration? _noRetry(int retryCount, Object error) => null;

enum SaveResult { success, failed, ignored }

@Riverpod(retry: _noRetry)
class NoticesNotifier extends _$NoticesNotifier {
  @override
  Future<NoticesState> build() async {
    final notices = await ref.watch(noticeRepositoryProvider).fetchNotices();
    return NoticesState(notices: notices);
  }

  NoticesState? get _current => state.value;

  Future<void> refresh() async {
    final previous = _current;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      return (previous ?? const NoticesState()).copyWith(
        notices: notices,
        pendingIds: const {},
        markingAll: false,
      );
    });
  }

  void setFilter(NoticeFilter filter) {
    final current = _current;
    if (current == null) return;
    state = AsyncData(current.copyWith(filter: filter));
  }

  void setCategory(NoticeCategory? category) {
    final current = _current;
    if (current == null) return;
    state = AsyncData(current.copyWith(category: category));
  }

  /// Expand/collapse in place. Opening an unread notice marks it read
  /// optimistically; a failed save rolls the flag back.
  Future<SaveResult> toggleExpanded(Notice notice) async {
    final current = _current;
    if (current == null) return SaveResult.ignored;
    final expanding = current.expandedId != notice.id;
    state = AsyncData(
      current.copyWith(expandedId: expanding ? notice.id : null),
    );
    if (expanding && !notice.isRead) {
      return setRead(notice.id, true);
    }
    return SaveResult.success;
  }

  /// Optimistic read/unread with rollback and double-tap protection.
  Future<SaveResult> setRead(String id, bool isRead) async {
    final current = _current;
    if (current == null || current.pendingIds.contains(id)) {
      return SaveResult.ignored;
    }
    final target = current.notices.where((n) => n.id == id).firstOrNull;
    if (target == null || target.isRead == isRead) return SaveResult.ignored;

    final previousNotices = current.notices;
    state = AsyncData(
      current.copyWith(
        notices: [
          for (final notice in current.notices)
            notice.id == id ? notice.copyWith(isRead: isRead) : notice,
        ],
        pendingIds: {...current.pendingIds, id},
      ),
    );

    try {
      final repository = ref.read(noticeRepositoryProvider);
      if (isRead) {
        await repository.markRead(id);
      } else {
        await repository.markUnread(id);
      }
      final latest = _current;
      if (latest != null) {
        state = AsyncData(
          latest.copyWith(pendingIds: {...latest.pendingIds}..remove(id)),
        );
      }
      return SaveResult.success;
    } catch (_) {
      // Roll back kindly: restore the exact previous list.
      final latest = _current;
      if (latest != null) {
        state = AsyncData(
          latest.copyWith(
            notices: previousNotices,
            pendingIds: {...latest.pendingIds}..remove(id),
          ),
        );
      }
      return SaveResult.failed;
    }
  }

  Future<SaveResult> markAllRead() async {
    final current = _current;
    if (current == null || current.markingAll || current.unreadCount == 0) {
      return SaveResult.ignored;
    }
    final unreadIds = current.notices
        .where((n) => !n.isRead)
        .map((n) => n.id)
        .toList();
    final previousNotices = current.notices;
    state = AsyncData(
      current.copyWith(
        notices: [
          for (final notice in current.notices) notice.copyWith(isRead: true),
        ],
        markingAll: true,
      ),
    );
    try {
      await ref.read(noticeRepositoryProvider).markAllRead(unreadIds);
      final latest = _current;
      if (latest != null) {
        state = AsyncData(latest.copyWith(markingAll: false));
      }
      return SaveResult.success;
    } catch (_) {
      final latest = _current;
      if (latest != null) {
        state = AsyncData(
          latest.copyWith(notices: previousNotices, markingAll: false),
        );
      }
      return SaveResult.failed;
    }
  }
}
