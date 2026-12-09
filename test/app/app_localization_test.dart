import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice101/app/app.dart';
import 'package:notice101/core/di/providers.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';
import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNoticeRepository implements NoticeRepository {
  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async => const [
    Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Morning class moved to 11:00 AM.',
      bodyBn: 'সকালের ক্লাস ১১:০০ টায় নেওয়া হয়েছে।',
      publishedAt: '09:00:00',
      isRead: false,
    ),
  ];

  @override
  Future<void> markRead(String id) async {}

  @override
  Future<void> markUnread(String id) async {}

  @override
  Future<int> markAllRead(List<String> ids) async => ids.length;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  setUp(() {
    rootBundle.clear();
  });

  Future<void> settleAsync(WidgetTester tester, Finder target) async {
    for (var i = 0; i < 40; i++) {
      await tester.runAsync(() async {
        await Future<void>.delayed(const Duration(milliseconds: 25));
      });
      await tester.pump();
      if (target.evaluate().isNotEmpty) {
        await tester.pumpAndSettle();
        return;
      }
    }
    await tester.pumpAndSettle();
  }

  Future<void> pumpLocalizedApp(
    WidgetTester tester, {
    required Locale startLocale,
    required Finder expectedText,
  }) async {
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
        startLocale: startLocale,
        saveLocale: false,
        child: ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            noticeRepositoryProvider.overrideWithValue(_FakeNoticeRepository()),
          ],
          child: const Notice101App(),
        ),
      ),
    );
    await settleAsync(tester, expectedText);
  }

  testWidgets('renders ChoiceChip and notices in English locale', (
    tester,
  ) async {
    await pumpLocalizedApp(
      tester,
      startLocale: const Locale('en'),
      expectedText: find.text('Class rescheduled'),
    );
    expect(find.byType(ChoiceChip), findsWidgets);
    expect(find.text('Class rescheduled'), findsOneWidget);
  });

  testWidgets('renders ChoiceChip and notices in Bangla locale', (
    tester,
  ) async {
    await pumpLocalizedApp(
      tester,
      startLocale: const Locale('bn'),
      expectedText: find.text('ক্লাসের সময় পরিবর্তন'),
    );
    expect(find.byType(ChoiceChip), findsWidgets);
    expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);
  });

  testWidgets('switches from English to Bangla without localization errors', (
    tester,
  ) async {
    await pumpLocalizedApp(
      tester,
      startLocale: const Locale('en'),
      expectedText: find.text('Class rescheduled'),
    );
    expect(find.text('Class rescheduled'), findsOneWidget);

    final screenContext = tester.element(find.text('Class rescheduled'));
    await screenContext.setLocale(const Locale('bn'));
    await settleAsync(tester, find.text('ক্লাসের সময় পরিবর্তন'));

    expect(find.byType(ChoiceChip), findsWidgets);
    expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);
  });
}
