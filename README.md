# Tarmoqda Candidate for Flutter

Flutter client for candidates on the Tarmoqda recruitment platform. This repository contains the Flutter implementation. The [Kotlin Multiplatform app](https://github.com/whoisjamie/tarmoqda-kmp) lives separately.

## Getting Started

Use a Flutter release that includes Dart 3.10.4 or newer within the Dart 3 series. From the repository root, run:

```sh
flutter pub get
flutter run
```

To use a development backend, run `flutter run --dart-define=API_BASE_URL=https://your-development-api.example/v1`. The default API URL is defined in `lib/app/config/env.dart`.

Run `flutter analyze` and `flutter test` for local checks. App configuration, routing, and localization live in `lib/app`. Shared API and storage code live in `lib/core`.

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
