
# Notice 101

A clean, calm, and scannable single-screen notice board built with **Flutter**, **Riverpod (with codegen)**, **GoRouter**, **Dio**, **Freezed**, and **EasyLocalization** (English & Bangla).


## Features


- **Mock API via Dio Adapter**: Serves 12 localized notices from `assets/data/notices.json` with a 5-second loading delay on `GET /notices` so skeleton placeholders are clearly visible.
- **Persistence**: Read/unread flags are kept in memory in the mock API and persisted to `SharedPreferences` so read state survives app restarts.
- **Optimistic Updates & Kind Rollback**:
  - Tapping a notice expands it in place and marks it read immediately (updating the unread badge at once).
  - **Mark all read** updates all notices optimistically.
  - Double-tap protection prevents duplicate in-flight requests.
  - Failed saves roll back cleanly and show a friendly localized snackbar with a **RETRY** action (no raw error strings).
- **Filtering & Bonus Features**:
  - `All`, `Unread` (with unread count badge), and category chips (`Exams`, `Classes`, `General`).
  - Pull-to-refresh.
  - Swipe left/right on any notice to toggle read/unread with **UNDO**.
  - Attachment chip shown on notices with links.
- **States**: Skeleton loading, Empty state (plus friendly "You're all caught up" for Unread), and Error state with Retry.
- **Theming & Localization**: Light/Dark mode using the brief's palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`), English (`en`) and Bangla (`bn`) via `easy_localization`.
- **Debug Options**: Tap the top-right `⋮` menu to toggle:
  - _Fail next load once_ (to demonstrate Error State + Retry)
  - _Fail next save once_ (to demonstrate Save Failed + Rollback)
  - _Toggle dark mode_
  - _Switch English / বাংলা_

## Architecture

  Clean feature-first MVC/layered architecture (every file kept under 200 lines):

```text
lib/
├── core/
│   ├── logger/         # AppLogger
│   ├── router/         # GoRouter setup
│   ├── theme/          # AppColors, AppSpacing, AppTheme, AppThemeMode
│   └── utils/          # TimeFormatter, AppSnackbars
├── features/
│   └── notices/
│       ├── data/       # MockNoticesAdapter (Dio), NoticeLocalStorage, NoticesRepositoryImpl
│       ├── domain/     # Freezed models (Notice, NoticesState, NoticeFilter), NoticesRepository interface
│       └── presentation/
│           ├── controllers/  # NoticesController (@riverpod)
│           ├── screens/      # NoticesScreen (never imports data layer)
│           └── widgets/      # NoticesAppBar, NoticeFilterBar, NoticeCard, Skeleton, Empty, Error
└── main.dart
```

## How to Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Verify Quality

```bash
flutter analyze
flutter test
```

## Key Decisions

- **Dio `HttpClientAdapter`**: Keeps the networking layer realistic (`GET /notices`, `POST /notices/{id}/read`, `POST /notices/read-all`) without needing a live backend.
- **Strict Layer Separation**: `NoticesScreen` and widgets only depend on `domain/` and `presentation/controllers/`, never `data/`.
- **Deterministic Error Testing**: Debug switches replace random failures so evaluators can reliably verify Error and Rollback states on demand.

## What I Would Do With More Time

- Add search with debouncing and highlighted matches.
- Open attachment URLs in an in-app viewer or external browser via `url_launcher`.
- Add golden tests for light/dark themes and Bangla/English layouts.
