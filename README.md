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
Deploy the generated `build/web` directory to Vercel. `vercel.json` contains the SPA fallback.

## Android release
```bash
flutter build apk --release
```
The APK is written to `build/app/outputs/flutter-apk/app-release.apk`. The Settings screen links to the repository's latest release when published.

## Offline operation
Records are stored locally with `shared_preferences` as JSON. They remain on the device/browser profile and are not automatically synchronized or backed up. Export audit data regularly.
