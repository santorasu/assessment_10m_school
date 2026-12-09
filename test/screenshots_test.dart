import 'dart:async';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice101/app/app.dart';
import 'package:notice101/core/di/providers.dart';
import 'package:notice101/features/notices/data/datasources/mock_notice_data.dart';
import 'package:notice101/features/notices/data/models/notice_dto.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';
import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeRepo implements NoticeRepository {
  _FakeRepo(this.mode);
  final String mode;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) {
    switch (mode) {
      case 'loading':
        return Completer<List<Notice>>().future;
      case 'error':
        return Future.error(Exception('offline'));
      case 'empty':
        return Future.value(const []);
      default:
        return Future.value(
          mockNoticesJson
              .map((json) => NoticeDto.fromJson(json).toEntity())
              .toList(),
        );
    }
  }

  @override
  Future<void> markRead(String id) async {}
  @override
  Future<void> markUnread(String id) async {}
  @override
  Future<int> markAllRead(List<String> ids) async => ids.length;
}

Future<void> _loadFonts() async {
  Future<ByteData> bytes(String path) async =>
      ByteData.view((await File(path).readAsBytes()).buffer);
  final roboto = FontLoader('Roboto')
    ..addFont(
      bytes('/usr/share/fonts/truetype/liberation/LiberationSans-Regular.ttf'),
    )
    ..addFont(
      bytes('/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf'),
    );
  await roboto.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(
      bytes(
        '${Platform.environment['HOME']}/workspace/tools/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
      ),
    );
  await icons.load();
}

void main() {
  // Golden screenshots are generated one-by-one (see README); they are
  // skipped in the normal test run to avoid localization asset races.
  final skipScreenshots = Platform.environment['SCREENSHOTS'] != '1';
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
    await _loadFonts();
  });

  Future<void> pumpApp(WidgetTester tester, String mode) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(780, 1688);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        child: ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            noticeRepositoryProvider.overrideWithValue(_FakeRepo(mode)),
          ],
          child: const Notice101App(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
  }

  for (final mode in ['loading', 'list', 'empty', 'error']) {
    testWidgets('screenshot $mode', (tester) async {
      await pumpApp(tester, mode);
      await expectLater(
        find.byType(Notice101App),
        matchesGoldenFile('goldens/$mode.png'),
      );
    }, skip: skipScreenshots);
  }

  testWidgets('screenshot expanded', (tester) async {
    await pumpApp(tester, 'list');
    await tester.tap(find.text('Class rescheduled'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
    await expectLater(
      find.byType(Notice101App),
      matchesGoldenFile('goldens/expanded.png'),
    );
  }, skip: skipScreenshots);
}
