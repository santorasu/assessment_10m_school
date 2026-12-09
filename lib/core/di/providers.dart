import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/notices/data/datasources/local_read_state_store.dart';
import '../../features/notices/data/datasources/mock_notice_api.dart';
import '../../features/notices/data/repositories/notice_repository_impl.dart';
import '../../features/notices/domain/repositories/notice_repository.dart';
import '../debug/debug_flags.dart';

/// Composition root. This is the only place that wires data-layer
/// implementations to domain contracts; screens never import data.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Overridden in main()'),
);

final debugFlagsProvider = Provider<DebugFlags>((ref) => DebugFlags());

final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
    ..httpClientAdapter = MockNoticeApiAdapter(
      debugFlags: ref.watch(debugFlagsProvider),
    );
  return NoticeRepositoryImpl(
    dio: dio,
    store: LocalReadStateStore(ref.watch(sharedPreferencesProvider)),
  );
});

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.system;
  void set(ThemeMode mode) => state = mode;
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
