<div align="center">

# LocalSongs

**A fast, ad-free offline music player for Android built with Flutter.**

[![Build & Release APK](https://github.com/BeLorenzo/LocalSongs/actions/workflows/build-apk.yml/badge.svg)](https://github.com/BeLorenzo/LocalSongs/actions/workflows/build-apk.yml)
[![Latest Release](https://img.shields.io/github/v/release/BeLorenzo/LocalSongs?color=1DB954)](https://github.com/BeLorenzo/LocalSongs/releases/latest)
[![Flutter](https://img.shields.io/badge/Flutter-3.29%2B-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![License: MIT](https://img.shields.io/github/license/BeLorenzo/LocalSongs)](LICENSE)

[Download APK](https://github.com/BeLorenzo/LocalSongs/releases/latest) · [Screenshots](#screenshots) · [Features](#features) · [Getting Started](#getting-started)

</div>

---

LocalSongs plays your local audio library directly from device storage — no ads, no tracking, no account, and no internet connection required (except for optional in-app update checks against GitHub Releases).

## Download

Grab the latest signed Android APK from **[GitHub Releases](https://github.com/BeLorenzo/LocalSongs/releases/latest)**.

> **Note:** Upgrading from `v1.0.x` to `v2.0.0` requires uninstalling the old APK first due to the package ID (`dev.belorenzo.localsongs`) and release signing key rotation.

## Screenshots

<table align="center">
  <tr>
    <td align="center"><img src="docs/screenshots/home.png" width="200" alt="Library" /></td>
    <td align="center"><img src="docs/screenshots/now-playing.png" width="200" alt="Now Playing" /></td>
    <td align="center"><img src="docs/screenshots/car-mode.png" width="200" alt="Car Mode" /></td>
    <td align="center"><img src="docs/screenshots/settings.png" width="200" alt="Settings" /></td>
  </tr>
  <tr>
    <td align="center"><b>Library</b></td>
    <td align="center"><b>Now Playing</b></td>
    <td align="center"><b>Car Mode</b></td>
    <td align="center"><b>Settings</b></td>
  </tr>
</table>

## Features

### Offline Playback & Queue
- **Custom Folder Scanning:** Choose any folders on internal storage or SD card (`.mp3`, `.flac`, `.wav`, `.aac`, `.m4a`, `.ogg`, `.opus`, `.wma`), scanned off the UI thread using `Isolate.run`.
- **Non-Repeating Shuffle:** Builds a shuffled deck so every track plays once before reshuffling.
- **Reorderable Queue:** Drag-to-reorder and remove tracks directly from the playback queue sheet.
- **Background Playback & Audio Focus:** Foreground media service with lock-screen/notification controls via `audio_service` and `audio_session`. Properly pauses during calls and only auto-resumes if playback was active before the interruption (never after manual pause or headphone disconnect).
- **Session Resume:** Remembers the last played track and position across restarts and preloads the mini-player ready to resume without auto-playing.

### Smart Library Management
- **Clean Titles:** Toggleable regex sanitizer that strips common noise tags like `[Official Video]`, `(Lyrics)`, `[HQ]`, `yt1s.com`, and downloader prefixes.
- **Short-Audio Filter:** Filters out short clips (voice notes, ringtones, notifications) using an estimated file-size threshold (~12 KB/s; off, >15s, >30s, >60s).
- **Flexible Sorting & Search:** Sort by newest, oldest, title (A–Z / Z–A), or artist (A–Z), with instant filtering across title, artist, and album.
- **Playlists, Favorites & File Tools:** Custom playlists, favorites list, track file details (format, size, path), library stats, temp cache cleanup, and native Android share sheet.

### Audio Controls & Native DSP
- **System Equalizer Bridge:** Launches the device's native equalizer / DSP panel (`AudioEffect` / Dolby Atmos / Wavelet) via a Kotlin `MethodChannel`, falling back to Android Sound Settings when no equalizer app is installed.
- **Playback Speed & Skip Step:** Persistent playback speed (`0.75x`, `1.0x`, `1.25x`, `1.5x`, `2.0x`) applied on launch, plus configurable rewind/forward intervals (`5s`, `10s`, `15s`, `30s`) with matching icons.
- **Sleep Timer:** Stops playback automatically after `15`, `30`, `45`, or `60` minutes.

### Car Mode
- Full-screen, high-contrast driving UI with oversized controls and keep-screen-on (`FLAG_KEEP_SCREEN_ON`).
- Configurable autoplay on entry and automatic launch/exit when Android enters system car mode (Android Auto via `UiModeManager`).
- Full-screen gestures: **tap** to play/pause, **swipe left/right** to skip tracks, and **double-tap** to toggle favorite with haptic feedback.

### Visual Customization & Updates
- **7 Languages (Live Switcher):** English (default), Italian, German, French, Spanish, Japanese, and Russian — switchable anytime in Settings without altering song titles.
- **Ambient Now Playing Background:** Smooth animated gradient derived from the active track's artwork palette.
- **8 Accent Colors** + **Pure AMOLED Black (`#000000`)** theme.
- **Seekbar Style:** Toggle between the animated *Wavy Seek Bar* and a classic linear slider.
- **In-App Update Checker:** Checks GitHub Releases (`/releases/latest`) with semver comparison and shows a themed changelog dialog linking directly to the APK asset.

## Tech Stack

| Layer | Technologies |
| --- | --- |
| Framework | Flutter (`3.29+`), Dart (`^3.7.0`) |
| Audio Engine | `just_audio`, `audio_service`, `audio_session` |
| Native Android | Kotlin `MethodChannel` / `EventChannel` (`system_equalizer`, `car_mode`, `car_mode_events`) |
| Storage & UI | `shared_preferences`, `path_provider`, `file_picker`, `permission_handler`, `share_plus` |
| Updates | `http`, `package_info_plus`, `url_launcher` |

## Project Structure

```text
lib/
├── main.dart                          # Entry point, theme builder & audio service init
├── l10n/                              # ARB translation files (en, it, de, fr, es, ja, ru)
├── models/
│   ├── playlist_model.dart            # Playlist serialization model
│   └── song_model.dart                # Track metadata, formatting & Clean Titles logic
├── services/
│   ├── audio_handler.dart             # just_audio + audio_service + interruption handling
│   ├── car_mode_service.dart          # Native keep-screen-on & Android Auto car-mode events
│   ├── settings_service.dart          # Persisted preferences & theme state
│   ├── storage_service.dart           # Isolate folder scan, sorting, stats & playlists CRUD
│   └── update_service.dart            # GitHub Releases API client & semver checker
└── ui/
    ├── screens/
    │   ├── home_screen.dart           # Library tabs (Songs, Playlists, Folders) & search
    │   ├── playlist_detail_screen.dart# Playlist & Favorites track list
    │   ├── now_playing_screen.dart    # Full player with gestures, controls & options menu
    │   ├── car_mode_screen.dart       # High-contrast driving UI with full-screen gestures
    │   └── settings_screen.dart       # Theme, audio, library & update settings
    └── widgets/
        ├── animated_equalizer.dart    # Animated playing indicator bars
        ├── artwork_widget.dart        # Deterministic gradient cover artwork
        ├── mini_player.dart           # Persistent bottom mini-player
        ├── queue_bottom_sheet.dart    # Drag-to-reorder playback queue sheet
        ├── sleep_timer_dialog.dart    # Sleep timer selector dialog
        ├── song_tile.dart             # Track row with playlist, share & file info menu
        ├── update_dialog.dart         # Themed in-app update dialog
        └── wavy_seek_bar.dart         # Animated wave seekbar widget
android/
└── app/src/main/kotlin/dev/belorenzo/localsongs/
    └── MainActivity.kt                # Native AudioEffect, wakelock & UiModeManager channels
test/
├── localization_test.dart
├── playlist_model_test.dart
├── settings_service_test.dart
├── song_model_test.dart
├── storage_service_test.dart
└── update_service_test.dart
```

## Getting Started

### Prerequisites
- **Flutter SDK** `>= 3.7.0` (tested on `3.29.0`)
- **Dart SDK** `^3.7.0`
- **JDK 17+** & **Android SDK** (NDK `27.0.12077973`)

### Local Development
```bash
git clone https://github.com/BeLorenzo/LocalSongs.git
cd LocalSongs
flutter pub get
flutter run
```

### Static Analysis & Tests
```bash
flutter analyze
flutter test
```

## Release Build & CI/CD

### Local Release Signing
No keystores or passwords are stored in this repository. To produce a signed release APK locally, create a gitignored `android/key.properties` file:

```properties
storePassword=your-store-password
keyPassword=your-key-password
keyAlias=localsongs
storeFile=upload-keystore.jks
```

Place your keystore at `android/app/upload-keystore.jks` and run:

```bash
flutter build apk --release
```

If `android/key.properties` is absent, Gradle automatically falls back to debug signing so contributors can build without secrets.

### GitHub Actions Workflow
The pipeline in [`.github/workflows/build-apk.yml`](.github/workflows/build-apk.yml):
1. Runs `flutter analyze` and `flutter test` as quality gates.
2. Configures Android release signing from repository secrets (`ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`). Tag builds (`v*`) fail fast if signing secrets are missing.
3. Compiles and uploads `app-release.apk` as a workflow artifact.
4. Automatically creates a **GitHub Release** with extracted Git tag notes on any `v*` tag push (e.g., `v2.0.1`).

## License

Released under the [MIT License](LICENSE).
