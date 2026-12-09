import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice101/core/di/providers.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';
import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice101/features/notices/presentation/providers/notices_notifier.dart';
import 'package:notice101/features/notices/presentation/providers/notices_state.dart';

Notice _notice(String id, {bool isRead = false}) => Notice(
  id: id,
  category: NoticeCategory.classes,
  titleEn: 'Title $id',
  titleBn: 'শিরোনাম $id',
  bodyEn: 'Body $id',
  bodyBn: 'বিবরণ $id',
  publishedAt: '09:00:00',
  isRead: isRead,
);

class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository(this.notices);
  List<Notice> notices;
  bool failSaves = false;
  Completer<void>? saveGate;
  int markReadCalls = 0;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async =>
      notices.where((n) => !unreadOnly || !n.isRead).toList();

  @override
  Future<void> markRead(String id) async {
    markReadCalls++;
    if (saveGate != null) await saveGate!.future;
    if (failSaves) throw Exception('save failed');
  }

  @override
  Future<void> markUnread(String id) async {
    if (failSaves) throw Exception('save failed');
  }

  @override
  Future<int> markAllRead(List<String> ids) async {
    if (failSaves) throw Exception('save failed');
    return ids.length;
  }
}

void main() {
  ProviderContainer buildContainer(FakeNoticeRepository repo) {
    final container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('optimistic mark-read rolls back when the save fails', () async {
    final repo = FakeNoticeRepository([
      _notice('a'),
      _notice('b', isRead: true),
    ])..failSaves = true;
    final container = buildContainer(repo);
    await container.read(noticesProvider.future);
    final notifier = container.read(noticesProvider.notifier);

    final result = await notifier.setRead('a', true);

    expect(result, SaveResult.failed);
    final state = container.read(noticesProvider).value!;
    expect(state.notices.firstWhere((n) => n.id == 'a').isRead, isFalse);
    expect(state.unreadCount, 1);
    expect(state.pendingIds, isEmpty);
  });

  test('unread filter and category filter narrow the visible list', () async {
    final repo = FakeNoticeRepository([
      _notice('a'),
      _notice('b', isRead: true),
      _notice('c'),
    ]);
    final container = buildContainer(repo);
    await container.read(noticesProvider.future);
    final notifier = container.read(noticesProvider.notifier);

    notifier.setFilter(NoticeFilter.unread);
    var state = container.read(noticesProvider).value!;
    expect(state.visibleNotices.map((n) => n.id), ['a', 'c']);

    notifier.setCategory(NoticeCategory.exams);
    state = container.read(noticesProvider).value!;
    expect(state.visibleNotices, isEmpty);
  });

  test('double tap during a pending save is ignored', () async {
    final repo = FakeNoticeRepository([_notice('a')])
      ..saveGate = Completer<void>();
    final container = buildContainer(repo);
    await container.read(noticesProvider.future);
    final notifier = container.read(noticesProvider.notifier);

    final first = notifier.setRead('a', true);
    // Optimistic state is visible immediately.
    expect(
      container.read(noticesProvider).value!.notices.single.isRead,
      isTrue,
    );
    final second = await notifier.setRead('a', true);
    expect(second, SaveResult.ignored);
    expect(repo.markReadCalls, 1);

    repo.saveGate!.complete();
    expect(await first, SaveResult.success);
  });

  test('mark all read rolls back on failure', () async {
    final repo = FakeNoticeRepository([_notice('a'), _notice('b')])
      ..failSaves = true;
    final container = buildContainer(repo);
    await container.read(noticesProvider.future);

    final result = await container.read(noticesProvider.notifier).markAllRead();

    expect(result, SaveResult.failed);
    expect(container.read(noticesProvider).value!.unreadCount, 2);
  });
}
