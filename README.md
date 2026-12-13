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
