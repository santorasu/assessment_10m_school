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

class _MultiLineNoticeRepository implements NoticeRepository {
  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async => const [
    Notice(
      id: 'n_007',
      category: NoticeCategory.events,
      titleEn: 'Science fair registration open',
      titleBn: 'বিজ্ঞান মেলার নিবন্ধন শুরু',
      bodyEn: 'Register your team for the science fair by Thursday. Each team can have up to three members and must submit an abstract along with the project prototype plan.',
      bodyBn: 'বৃহস্পতিবারের মধ্যে বিজ্ঞান মেলার জন্য আপনার দল নিবন্ধন করুন। প্রতি দলে সর্বোচ্চ তিনজন থাকতে পারবে এবং প্রজেক্টের সংক্ষিপ্ত বিবরণ জমা দিতে হবে।',
      publishedAt: '10:20:00',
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

  testWidgets(
    'NoticeCard does not overflow while expanding, collapsing, or switching locale',
    (tester) async {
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
          startLocale: const Locale('bn'),
          saveLocale: false,
          child: ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(prefs),
              noticeRepositoryProvider.overrideWithValue(
                _MultiLineNoticeRepository(),
              ),
            ],
            child: const Notice101App(),
          ),
        ),
      );

      for (var i = 0; i < 40; i++) {
        await tester.runAsync(() async {
          await Future<void>.delayed(const Duration(milliseconds: 25));
        });
        await tester.pump();
        if (find.text('বিজ্ঞান মেলার নিবন্ধন শুরু').evaluate().isNotEmpty) {
          await tester.pumpAndSettle();
          break;
        }
      }

      // Expand notice and step through animation frames.
      await tester.tap(find.text('বিজ্ঞান মেলার নিবন্ধন শুরু'));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 20));
      }
      await tester.pumpAndSettle();

      // Collapse notice and step through shrinking AnimatedSize frames.
      await tester.tap(find.text('বিজ্ঞান মেলার নিবন্ধন শুরু'));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 20));
      }
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'Settings sheet does not overflow and switching locale shrinks NoticeCard cleanly',
    (tester) async {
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
          startLocale: const Locale('en'),
          saveLocale: false,
          child: ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(prefs),
              noticeRepositoryProvider.overrideWithValue(
                _MultiLineNoticeRepository(),
              ),
            ],
            child: const Notice101App(),
          ),
        ),
      );

      for (var i = 0; i < 40; i++) {
        await tester.runAsync(() async {
          await Future<void>.delayed(const Duration(milliseconds: 25));
        });
        await tester.pump();
        if (find.text('Science fair registration open').evaluate().isNotEmpty) {
          await tester.pumpAndSettle();
          break;
        }
      }

      // Expand the longer English body so switching to Bangla shrinks AnimatedSize.
      await tester.tap(find.text('Science fair registration open'));
      await tester.pumpAndSettle();

      // Open the settings bottom sheet on a 390x844 phone viewport.
      await tester.tap(find.byIcon(Icons.tune));
      await tester.pumpAndSettle();

      expect(find.text('বাংলা'), findsOneWidget);
      await tester.tap(find.text('বাংলা'));
      for (var i = 0; i < 40; i++) {
        await tester.runAsync(() async {
          await Future<void>.delayed(const Duration(milliseconds: 25));
        });
        await tester.pump(const Duration(milliseconds: 20));
        if (find.text('বিজ্ঞান মেলার নিবন্ধন শুরু').evaluate().isNotEmpty) {
          break;
        }
      }

      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 20));
      }
      await tester.pumpAndSettle();

      expect(find.text('বিজ্ঞান মেলার নিবন্ধন শুরু'), findsOneWidget);
    },
  );
}
