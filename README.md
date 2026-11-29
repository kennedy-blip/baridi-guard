# BaridiGuard

Cold-room and vaccine thermal hold-time operations workspace built with Flutter and Dart.

## Safety note
The thermal model is an operational planning estimate only. It is not a validated vaccine stability model, does not replace calibrated continuous monitoring, and must never be used alone to release or discard stock. Follow national cold-chain procedures, product-specific stability data, and facility escalation rules.

## Requirements
- Flutter stable (Dart version compatible with `pubspec.yaml`)
- Android SDK for APK builds

## Run
```bash
flutter pub get
flutter run -d chrome
flutter run -d <android-device-id>
```

## WebAssembly build
```bash
flutter build web --wasm --release
```
Deploy the generated `build/web` directory to Vercel (`vercel --prod` from the repository root after installing the Vercel CLI). `vercel.json` points Vercel at `build/web` and configures the SPA fallback.

## Android release
```bash
flutter build apk --release
```
The APK is written to `build/app/outputs/flutter-apk/app-release.apk`. The Settings screen links to the repository's latest release when published.

## Offline operation
Records are stored locally with `shared_preferences` as JSON. They remain on the device/browser profile and are not automatically synchronized or backed up. Export audit data regularly.
\n## Publish an APK release\nCreate and push a version tag, for example `git tag v1.0.0 && git push origin v1.0.0`. The Android Release workflow builds the APK and attaches it to the GitHub Release. The in-app APK link opens the latest release page.\n\n## Important deployment limitations\nThe current app is an offline local-record prototype. Role selection is a local UI preference, not authentication or a security boundary. There is no sensor integration, remote sync, validated vaccine thermal model, server-side audit trail, or formal stock disposition workflow. Do not use its estimated hours to determine vaccine viability. Complete facility validation, security review, backup/export, and cold-chain authority approval before operational deployment.\n