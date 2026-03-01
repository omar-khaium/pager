# Pager

Production-ready Flutter starter configured with:
- Bloc + Clean Architecture baseline (ally-style structure)
- Firebase bootstrap hooks (push notification ready)
- Patrol UI test scaffolding
- Fastlane + GitHub Actions for Firebase App Distribution on `main`

## Project structure
- `lib/core/config`: app bootstrap and dependency registration (`sl`)
- `lib/core/shared`: shared exports, failure models, theme
- `lib/features/*`: feature-first clean architecture modules

## Run locally
```bash
flutter pub get
flutter run
```

## Firebase setup
1. Install FlutterFire CLI and Firebase CLI.
2. Run:
   ```bash
   flutterfire configure
   ```
3. Replace the placeholder `lib/firebase_options.dart` with generated values.
4. Add native files:
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`
5. Enable Firebase at runtime:
   ```bash
   flutter run --dart-define=FIREBASE_ENABLED=true
   ```

## Patrol UI tests
```bash
dart pub global activate patrol_cli
patrol test -t patrol_test/auth_flow_test.dart
```

Current baseline includes Android Patrol instrumentation setup.
For iOS Patrol execution, add a dedicated `RunnerUITests` target in Xcode.

## CI/CD setup for Firebase App Distribution
Configure these GitHub secrets:
- `FIREBASE_ANDROID_APP_ID`
- `FIREBASE_TOKEN`
- `FIREBASE_TESTER_GROUPS` (optional)

On each push to `main`, workflow `Firebase App Distribution` builds and uploads Android release APK.
