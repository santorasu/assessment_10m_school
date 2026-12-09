import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice101/core/debug/debug_flags.dart';
import 'package:notice101/core/errors/failure.dart';
import 'package:notice101/features/notices/data/datasources/local_read_state_store.dart';
import 'package:notice101/features/notices/data/datasources/mock_notice_api.dart';
import 'package:notice101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<NoticeRepositoryImpl> buildRepo(DebugFlags flags) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
      ..httpClientAdapter = MockNoticeApiAdapter(
        debugFlags: flags,
        loadDelay: Duration.zero,
        saveDelay: Duration.zero,
      );
    return NoticeRepositoryImpl(dio: dio, store: LocalReadStateStore(prefs));
  }

  test('fetches 12 notices and filters unread', () async {
    final repo = await buildRepo(DebugFlags());
    final all = await repo.fetchNotices();
    final unread = await repo.fetchNotices(unreadOnly: true);
    expect(all, hasLength(12));
    expect(unread.every((n) => !n.isRead), isTrue);
    expect(unread.length, all.where((n) => !n.isRead).length);
  });

  test('markRead persists locally and survives a fresh mock API', () async {
    final flags = DebugFlags();
    final repo = await buildRepo(flags);
    await repo.markRead('n_001');
    // Simulate restart: new Dio + fresh mock seed, same SharedPreferences.
    final prefs = await SharedPreferences.getInstance();
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
      ..httpClientAdapter = MockNoticeApiAdapter(
        debugFlags: flags,
        loadDelay: Duration.zero,
        saveDelay: Duration.zero,
      );
    final restarted = NoticeRepositoryImpl(
      dio: dio,
      store: LocalReadStateStore(prefs),
    );
    final notices = await restarted.fetchNotices();
    expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
  });

  test('debug fail-next-load throws a friendly NetworkFailure once', () async {
    final repo = await buildRepo(DebugFlags(failNextLoad: true));
    await expectLater(repo.fetchNotices(), throwsA(isA<NetworkFailure>()));
    expect(await repo.fetchNotices(), hasLength(12));
  });

  test('debug fail-next-save throws SaveFailure', () async {
    final repo = await buildRepo(DebugFlags(failNextSave: true));
    await expectLater(repo.markRead('n_001'), throwsA(isA<SaveFailure>()));
  });
}
