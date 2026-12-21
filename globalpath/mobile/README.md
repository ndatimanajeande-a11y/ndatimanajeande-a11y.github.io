# GlobalPath Android (Flutter)

This folder is the planned home for the GlobalPath Android application.

**Current status:** planning/documentation stage. The Flutter application has not yet been generated, and no backend or production integrations are connected.

## Product
GlobalPath helps people discover and navigate education, skills, work, leadership and enterprise opportunities through country-aware guidance.

## Technology direction
- Flutter / Dart
- Riverpod for state management
- go_router for navigation
- Supabase for authentication, PostgreSQL and secure backend functions (pending project setup)
- Firebase Cloud Messaging for optional push notifications (later phase)

## Setup
Once the Flutter project is generated, install the Flutter SDK and Android toolchain, then run:

```bash
flutter doctor
flutter pub get
flutter analyze
flutter test
flutter run
```

## Implementation plan
See [ANDROID-IMPLEMENTATION-PLAN.md](../ANDROID-IMPLEMENTATION-PLAN.md) for architecture, feature scope, data model, security, phases and release criteria.

## Important
Do not add production secrets to this repository. Do not label demo data as live opportunities. Keep the existing website in the parent `globalpath/` folder intact while building the Android app here.
