import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsongs/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SettingsService Tests', () {
    test('Valori di default e persistenza di tutte le impostazioni', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final settings = SettingsService(prefs);

      expect(settings.accentColor.toARGB32(), const Color(0xFF1DB954).toARGB32());
      expect(settings.isAmoledBlack, isFalse);
      expect(settings.backgroundColor.toARGB32(), const Color(0xFF121212).toARGB32());
      expect(settings.surfaceColor.toARGB32(), const Color(0xFF1E1E1E).toARGB32());
      expect(settings.cardColor.toARGB32(), const Color(0xFF242424).toARGB32());
      expect(settings.isWavySeekBar, isTrue);
      expect(settings.minDurationSeconds, 0);
      expect(settings.cleanTitlesEnabled, isTrue);
      expect(settings.playbackSpeed, 1.0);
      expect(settings.seekStepSeconds, 10);
      expect(settings.carModeAutoplay, isTrue);
      expect(settings.autoCarModeOnAndroidAuto, isTrue);
      expect(settings.languageCode, 'en');
      expect(settings.locale, const Locale('en'));

      await settings.setAccentColor(const Color(0xFF00E5FF));
      await settings.setAmoledBlack(true);
      await settings.setWavySeekBar(false);
      await settings.setMinDurationSeconds(30);
      await settings.setCleanTitlesEnabled(false);
      await settings.setPlaybackSpeed(1.25);
      await settings.setSeekStepSeconds(15);
      await settings.setCarModeAutoplay(false);
      await settings.setAutoCarModeOnAndroidAuto(false);
      await settings.setLanguageCode('ja');

      expect(settings.accentColor.toARGB32(), const Color(0xFF00E5FF).toARGB32());
      expect(settings.isAmoledBlack, isTrue);
      expect(settings.backgroundColor.toARGB32(), 0xFF000000);
      expect(settings.surfaceColor.toARGB32(), const Color(0xFF101010).toARGB32());
      expect(settings.cardColor.toARGB32(), const Color(0xFF161616).toARGB32());
      expect(settings.isWavySeekBar, isFalse);
      expect(settings.minDurationSeconds, 30);
      expect(settings.cleanTitlesEnabled, isFalse);
      expect(settings.playbackSpeed, 1.25);
      expect(settings.seekStepSeconds, 15);
      expect(settings.carModeAutoplay, isFalse);
      expect(settings.autoCarModeOnAndroidAuto, isFalse);
      expect(settings.languageCode, 'ja');
      expect(settings.locale, const Locale('ja'));

      // Verifica ricaricamento persistito da SharedPreferences
      final reloaded = SettingsService(prefs);
      expect(reloaded.accentColor.toARGB32(), const Color(0xFF00E5FF).toARGB32());
      expect(reloaded.isAmoledBlack, isTrue);
      expect(reloaded.isWavySeekBar, isFalse);
      expect(reloaded.minDurationSeconds, 30);
      expect(reloaded.cleanTitlesEnabled, isFalse);
      expect(reloaded.playbackSpeed, 1.25);
      expect(reloaded.seekStepSeconds, 15);
      expect(reloaded.carModeAutoplay, isFalse);
      expect(reloaded.autoCarModeOnAndroidAuto, isFalse);
      expect(reloaded.languageCode, 'ja');
      expect(reloaded.locale, const Locale('ja'));
    });
  });
}
