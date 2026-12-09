# Notice 101

A bilingual (English/Bangla) notice board on a single screen. Unread notices
stand out, tapping a notice expands it in place and marks it read instantly
(optimistically), and a failed save rolls back kindly with a Retry snackbar.

## How to run

Requirements: latest stable Flutter (built with Flutter 3.50.1 / Dart 3.14).

```sh
flutter pub get
dart run build_runner build   # Riverpod + Freezed + JSON codegen
flutter run                   # or: flutter run -d chrome
```

Checks:

```sh
dart format lib test
flutter analyze
flutter test
```

Screenshot goldens are generated one state at a time (localization assets race
when run together), e.g.:

```sh
SCREENSHOTS=1 flutter test test/screenshots_test.dart \
  --plain-name 'screenshot list' --update-goldens
```

## What is implemented

- Single Notices screen (go_router, one route), expand-in-place, no detail page.
- Mock API via a Dio `HttpClientAdapter` (`MockNoticeApiAdapter`):
  `GET /notices` (5-second delay, skeleton loading), `GET /notices?filter=unread`,
  `POST /notices/{id}/read`, `POST /notices/{id}/unread`,
  `POST /notices/read-all`. Read flags live in memory in the mock API and are
  also persisted with SharedPreferences, so they survive an app restart.
- 12 fictional notices in English and Bangla. Note: the brief text says 12
  notices but its JSON lists 5; the 5 were kept and 7 similar fictional ones
  added in the same shape (categories, times, read flags, attachment links).
- Loading skeletons, empty state, error state with Retry, pull-to-refresh.
- All / Unread filter chips with a live unread badge that counts down at once;
  the Unread filter shows a friendly "You're all caught up" empty view.
- Optimistic mark-as-read on open and Mark all read, both with rollback and a
  friendly snackbar with Retry on failure. No raw errors in the UI.
- Double-tap protection via a pending-id set in the notifier state.
- Debug switches (tune icon, top right): fail next load once, fail next save
  once, empty response — deterministic, no random errors. On web,
  `?failLoad=1` / `?empty=1` also work for demos/screenshots.
- Bonus: category filter chips, swipe to mark read/unread with Undo,
  attachment chip when a notice has a link.
- English/Bangla with easy_localization; no hard-coded user text in widgets.
- Light and dark themes from the brief palette
  (#0891B2, #E6F6FA, #0F2530, #E5484D); colours/spacing come from the theme
  (an `AppSpacing` theme extension), sizes scale with flutter_screenutil.
- Unread is obvious without colour alone: accent bar, NEW badge, bold title,
  stronger border; read items fade and show a done-all icon.

## Architecture (Clean Architecture)

```
lib/
  app/            router, theme (palette + spacing extension)
  core/           DI composition root, debug flags, failures, locale keys
  features/notices/
    domain/       Notice entity (Freezed), NoticeRepository contract
    data/         DTO (Freezed/JSON), Dio mock adapter, local store, repo impl
    presentation/ Riverpod notifier (codegen), screen, widgets
```

Screens never import the data layer. The only place that wires implementations
to contracts is `lib/core/di/providers.dart`. State is a Freezed
`NoticesState` held by a `@Riverpod` AsyncNotifier (automatic retry disabled
so the error state stays until the user taps Retry).

## Key decisions

- Dio mock adapter instead of a plain fake class, so the repository exercises
  the real Dio request/response path and swapping in a real API later only
  changes the adapter/base URL.
- Optimistic updates live in the notifier: it snapshots the previous list,
  flips flags immediately, and restores the snapshot on failure. The UI only
  receives a `SaveResult` and shows a kind snackbar.
- Local read flags overlay the mock API response, because the mock reseeds on
  restart while SharedPreferences does not.
- The 5-second load delay follows the brief's States section (the Mock API
  table mentions ~0.5s; the explicit "verify skeleton during those 5 seconds"
  requirement won).

## What I cut

- No separate detail screen (by design), no search, no pagination — 12 mock
  notices do not need them.
- No real backend, auth, or push notifications (mock data only, per brief).
- Attachment links are fictional `example.com` URLs.

## With more time

- Real API integration with token refresh and offline cache (e.g. Drift).
- Widget/integration tests for swipe + snackbar flows, and golden tests in CI.
- A true device screen recording (see below), Bangla font bundling, and
  accessibility passes (semantics labels, larger text scaling checks).

## Screenshots and recording

Screenshots (loading, list, expanded, empty, error) are in
`docs/screenshots/`, rendered from the real widget tree via golden tests at
390x844. `docs/screenshots/notice101-demo-30s.mp4` is a 30-second MP4
slideshow of those screenshots — it is **not** a live device
screen recording, because no device/emulator or working headless browser was
available in the build environment. The web build itself compiles
(`flutter build web`) and can be recorded manually with `flutter run -d chrome`.

## AI usage log

All prompts used for this build, one by one:

1. User prompt: "assessment ta complete kore dao clean architecture, Riverpod,
   ScreenUtils and modern project e ja ja lage," (with `Assessment_Brief.pdf`
   attached).
2. Build prompt given to the coding agent: "Complete the Flutter assessment in
   ~/workspace/user/files/Assessment_Brief.pdf. Read it fully first. Build a
   polished modern Flutter project at ~/workspace/notice101. User specifically
   wants Clean Architecture, Riverpod, ScreenUtils (flutter_screenutil), and
   modern project practices. Follow brief stack: latest stable Flutter/Dart 3,
   flutter_riverpod + riverpod_annotation codegen, go_router, dio with mock
   adapter/fake API, freezed, easy_localization (EN/BN, no hard-coded user
   text), feature folders features/notices/{data,domain,presentation}, screens
   never import data layer, theme colors/spacing, light+dark, palette #0891B2
   #E6F6FA #0F2530 #E5484D. Features: single Notices screen, 5-second mock
   loading with skeletons, empty state, error+retry, pull-to-refresh,
   All/Unread chips + unread badge countdown, category chips bonus, expand in
   place on tap + optimistic mark-read instantly, mark all read, rollback +
   friendly snackbar Retry on failed save, double-tap protection, debug switch
   to fail next load/save once, read state persists across restart via local
   storage, swipe read/unread with undo bonus, attachment chip if link. Mock
   data: brief says 12 notices EN/BN but JSON lists 5; create 12 fictional
   notices based on the 5 + 7 similar. Deliverables: git repo with at least 3
   meaningful commits, flutter analyze clean, dart format, tests, README with
   how to run/key decisions/what cut/more time/AI usage log, screenshots, and
   a 30-second screen recording if feasible (otherwise a 30s MP4 slideshow of
   screenshots, noted in README). Zip the project excluding build/.dart_tool.
   Do not push to GitHub or submit anywhere."

AI (Muse) wrote the code, tests, README and generated the screenshots/video
under the developer's direction; every file and design choice is documented
above and in code comments.
