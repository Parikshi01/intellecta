# Intellecta — The Social Network for Ideas

A premium, dark-mode-first Flutter **frontend UI** for an AI-powered social
platform for researchers, scientists, engineers, and students. No backend,
no Firebase, no API calls — every screen runs on static dummy data so the
whole app is instantly runnable and demo-able.

## Getting started

This archive ships the **Dart/Flutter source** (`lib/`, `pubspec.yaml`,
`assets/`) but not the generated native platform folders (`android/`,
`ios/`, `web/`), since those are machine-specific scaffolding. To run it:

```bash
# 1. Scaffold a new Flutter project shell (creates android/ios/web/etc.)
flutter create --project-name intellecta --org com.yourcompany intellecta_app
cd intellecta_app

# 2. Drop this archive's pubspec.yaml, lib/, and assets/ into place,
#    overwriting the generated defaults.

flutter pub get
flutter run
```

Requires Flutter 3.22+ / Dart 3.4+ (Material 3).

> This project was generated in a sandboxed environment without access to
> the Flutter SDK or pub.dev, so `flutter pub get` / `flutter analyze` have
> **not** been run against it here. The code follows current, stable Flutter
> APIs throughout, but please run `flutter pub get && flutter analyze` first
> and fix any last-mile issues (icon name typos, package version pins) —
> they should be minor if any turn up.

## Folder structure

```
lib/
  main.dart                      # App entrypoint (Riverpod + GoRouter + theme)
  core/
    theme/                       # Design tokens: colors, spacing, radius, type, ThemeData
    router/                      # GoRouter route table + page transitions
    widgets/                     # Reusable components (buttons, cards, chips, inputs…)
  data/
    models/                      # Plain Dart models (User, Post, Comment, Notification…)
    dummy/                       # Static dummy datasets powering every screen
  features/
    splash/            auth/            interests/
    shell/                        # Bottom-nav scaffold + FAB
    home/               explore/         ai_assistant/
    paper_reader/       profile/         messaging/
    notifications/      search/          communities/
    settings/           create_post/
```

Each feature follows `presentation/` (screens + feature-local widgets) —
ready to grow into `domain/` and `data/` layers once a real backend is wired
up, without disturbing the folder shape.

## Design system

All visual constants live in `core/theme` — colors, spacing, radius and
typography are tokens, never inline hex/magic numbers, so restyling is a
one-file change.

| Token | Value |
|---|---|
| Background | `#0D1117` |
| Surface | `#161B22` |
| Card | `#1F2937` |
| Accent | `#3B82F6` |
| Success / Warning / Error | `#10B981` / `#F59E0B` / `#EF4444` |
| Font | Inter (via `google_fonts`) |
| Icons | Material Symbols Rounded |

## Screens included

Splash · Login · Signup · Interests Selection · Home Feed · Explore ·
AI Assistant · Paper Reader · Profile · Edit Profile · Messaging (list + chat)
· Notifications · Search · Communities · Settings · Create Post.

## Notes for wiring up a real backend

- Replace `data/dummy/*` with repository calls (Riverpod `FutureProvider`s
  slot in cleanly next to the existing static getters).
- `AppRouter` in `core/router/app_router.dart` is the single source of truth
  for navigation — add auth guards there when a real session exists.
- `FeedPostCard`, `AppButton`, `AppChip`, etc. are pure presentation
  components with callbacks (`onLike`, `onBookmark`, `onPressed`…) — no
  network code to remove.
