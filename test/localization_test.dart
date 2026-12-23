import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsongs/l10n/generated/app_localizations.dart';
import 'package:localsongs/services/settings_service.dart';

void main() {
  group('Localization Tests', () {
    test('supports all 7 expected locales with English default', () {
      final codes = SettingsService.supportedLanguages.map((l) => l.code).toList();
      expect(codes, ['en', 'it', 'de', 'fr', 'es', 'ja', 'ru']);
      expect(
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
        containsAll(codes),
      );
    });

    test('loads every locale cleanly with valid non-empty strings', () async {
      final loaded = <String, AppLocalizations>{};
      for (final lang in SettingsService.supportedLanguages) {
        final l10n = await AppLocalizations.delegate.load(Locale(lang.code));
        loaded[lang.code] = l10n;

        expect(l10n.settingsAndInfo, isNotEmpty);
        expect(l10n.tabSongs, isNotEmpty);
        expect(l10n.unknownArtist, isNotEmpty);
        expect(l10n.songsCount(1), isNotEmpty);
        expect(l10n.songsCount(5), isNotEmpty);
        expect(l10n.downloadAndUpdate, isNotEmpty);
        expect(l10n.carModeHeader, isNotEmpty);
      }

      expect(loaded['en']!.tabSongs, 'SONGS');
      expect(loaded['it']!.tabSongs, 'BRANI');
      expect(loaded['de']!.tabSongs, 'TITEL');
      expect(loaded['fr']!.tabSongs, 'TITRES');
      expect(loaded['es']!.tabSongs, 'CANCIONES');
      expect(loaded['ja']!.tabSongs, '曲');
      expect(loaded['ru']!.tabSongs, 'ТРЕКИ');
      expect(loaded['ru']!.songsCount(2), '2 трека');
    });
  });
}
